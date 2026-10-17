From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utm: 4.7.5 -> 5.0.8
Date: Sat, 17 Oct 2026 19:12:23 +0000
Message-ID: <575367.patch.dce0de676688@nixpkgs.nixlore.dev>
In-Reply-To: <575367@nixpkgs.nixlore.dev>
References: <575367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575367/commits/dce0de676688dfa77408d6ba4c2598ba9b7d0482
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ut/utm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/utm/package.nix b/pkgs/by-name/ut/utm/package.nix
index 9ff5f1ad57a0..d949f51fbf16 100644
--- a/pkgs/by-name/ut/utm/package.nix
+++ b/pkgs/by-name/ut/utm/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "utm";
-  version = "4.7.5";
+  version = "5.0.8";
 
   src = fetchurl {
     url = "https://github.com/utmapp/UTM/releases/download/v${finalAttrs.version}/UTM.dmg";
-    hash = "sha256-qENck8+1+Lv+6ksTTPrRrGa2djK3XkOMY7GorgQ77w4=";
+    hash = "sha256-ey17LioCs94XV+8ZqPNlc+bZzOroyMygq8vKpKhSAZo=";
   };
 
   nativeBuildInputs = [
