From: "gabriel" <36668882+gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] updating hyprshade to 4.0.0
Date: Sun, 03 Aug 2025 11:52:51 +0000
Message-ID: <430611.patch.309f0f3d3406@nixpkgs.nixlore.dev>
In-Reply-To: <430611@nixpkgs.nixlore.dev>
References: <430611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430611/commits/309f0f3d3406c163d5fe3313a62b4757eaa82af2
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/hyprwm/hyprshade/default.nix             | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
index 8eaaadb3a86e..eb4786e322b2 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
@@ -11,14 +11,13 @@
 
 buildPythonPackage rec {
   pname = "hyprshade";
-  version = "3.2.1";
+  version = "4.0.0";
   format = "pyproject";
-
   src = fetchFromGitHub {
     owner = "loqusion";
     repo = "hyprshade";
     tag = version;
-    hash = "sha256-MlbNE9n//Qb6OJc3DMkOpnPtoodfV8JlG/I5rOfWMtQ=";
+    hash = "sha256-11waygndqycnbhan0ks3f4dqgi6lx81cw1x82afs6f6000ia2win=";
   };
 
   nativeBuildInputs = [
