From: "Issai H" <git@issai.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-material-you-colors: 2.2.0 -> 2.3.0
Date: Sat, 28 Nov 2026 23:45:04 +0000
Message-ID: <594790.patch.4d8f9c2d1846@nixpkgs.nixlore.dev>
In-Reply-To: <594790@nixpkgs.nixlore.dev>
References: <594790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594790/commits/4d8f9c2d1846f10704df9069ca42529663641af6
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kde-material-you-colors/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kd/kde-material-you-colors/package.nix b/pkgs/by-name/kd/kde-material-you-colors/package.nix
index c4bbbcb575f7..bd407c9b90c1 100644
--- a/pkgs/by-name/kd/kde-material-you-colors/package.nix
+++ b/pkgs/by-name/kd/kde-material-you-colors/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonPackage (finalAttrs: {
   pname = "kde-material-you-colors";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "luisbocanegra";
     repo = "kde-material-you-colors";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sN7u3jePevJnTHhQL6eAYKU2AD2QNW7VYuEHLN5RsK8=";
+    hash = "sha256-B0KlFbuiELrZnFoVZ7gBv5xZkd77DfpdXiHlSdQ1bgw=";
   };
 
   patches = [
@@ -28,6 +28,7 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
     materialyoucolor
     python-magic
     pywal16
+    pygobject3
   ];
 
   postInstall = ''
