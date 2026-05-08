From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] friture: fix
Date: Fri, 08 May 2026 12:45:27 +0000
Message-ID: <518047.patch.853d1d6f2ff4@nixpkgs.nixlore.dev>
In-Reply-To: <518047@nixpkgs.nixlore.dev>
References: <518047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518047/commits/853d1d6f2ff4ac917bc5a875c55d17fc4a243bc6
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/friture/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/friture/package.nix b/pkgs/by-name/fr/friture/package.nix
index b2defd58301a..12498529dec9 100644
--- a/pkgs/by-name/fr/friture/package.nix
+++ b/pkgs/by-name/fr/friture/package.nix
@@ -38,7 +38,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # Not actually used, dropped from nixpkgs
   pythonRemoveDeps = [ "pyrr" ];
 
-  buildInputs = with qt5; [ qtquickcontrols2 ];
+  buildInputs = with qt5; [
+    qtquickcontrols
+    qtquickcontrols2
+  ];
 
   propagatedBuildInputs = with python3Packages; [
     platformdirs
