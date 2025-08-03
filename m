From: "gabriel" <36668882+gfsd3v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixing sha256 hash
Date: Sun, 03 Aug 2025 11:52:52 +0000
Message-ID: <430611.patch.9741f9de716a@nixpkgs.nixlore.dev>
In-Reply-To: <430611@nixpkgs.nixlore.dev>
References: <430611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430611/commits/9741f9de716a09d4c7d26758ed46fd0a4b69f602
X-GitHub-Login: gfsd3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hyprwm/hyprshade/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
index eb4786e322b2..5a5be8e35995 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprshade/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "loqusion";
     repo = "hyprshade";
     tag = version;
-    hash = "sha256-11waygndqycnbhan0ks3f4dqgi6lx81cw1x82afs6f6000ia2win=";
+    hash = "sha256-NnKhIgDAOKOdEqgHzgLq1MSHG3FDT2AVXJZ53Ozzioc=";
   };
 
   nativeBuildInputs = [
