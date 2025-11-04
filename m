From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system76-wallpapers: 0-unstable-2024-04-26 -> 0-unstable-2025-10-27
Date: Tue, 04 Nov 2025 12:25:28 +0000
Message-ID: <458447.patch.92e975fd3850@nixpkgs.nixlore.dev>
In-Reply-To: <458447@nixpkgs.nixlore.dev>
References: <458447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458447/commits/92e975fd3850f45c4389703c820e3487783ccd56
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system76-wallpapers/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sy/system76-wallpapers/package.nix b/pkgs/by-name/sy/system76-wallpapers/package.nix
index f318bb351622..c0d24ec19d93 100644
--- a/pkgs/by-name/sy/system76-wallpapers/package.nix
+++ b/pkgs/by-name/sy/system76-wallpapers/package.nix
@@ -8,15 +8,15 @@
 
 stdenvNoCC.mkDerivation {
   pname = "system76-wallpapers";
-  version = "0-unstable-2024-04-26";
+  version = "0-unstable-2025-10-27";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "system76-wallpapers";
-    rev = "ff1e25c79d10c699dfb695374d5ae7b3f8031b2b";
+    rev = "c9a5b3943e7fdab96e1cbbdbca1a7ebca371fc3c";
     forceFetchGit = true;
     fetchLFS = true;
-    hash = "sha256-5rddxbi/hRPy93DqswG54HzWK33Y5TteGB8SKjLXJZk=";
+    hash = "sha256-2M6cFuQMjG0edhZIuxw0LLLoau6Np9igVG22bhBUE3Y=";
   };
 
   prePatch = ''
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation {
     description = "Wallpapers for System76 products";
     homepage = "https://system76.com/";
     license = with lib.licenses; [
-      unfree # No license specified
+      cc-by-sa-40
     ];
     maintainers = with lib.maintainers; [ pandapip1 ];
     platforms = lib.platforms.all;
