From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sdroxide: fix `meta.homepage`
Date: Sun, 23 Aug 2026 21:18:44 +0000
Message-ID: <555859.patch.8442f3c4ca9c@nixpkgs.nixlore.dev>
In-Reply-To: <555859@nixpkgs.nixlore.dev>
References: <555859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555859/commits/8442f3c4ca9c91746995d30bed6922582702798e
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdroxide/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdroxide/package.nix b/pkgs/by-name/sd/sdroxide/package.nix
index 5624f6b1768b..2e4d2b26a442 100644
--- a/pkgs/by-name/sd/sdroxide/package.nix
+++ b/pkgs/by-name/sd/sdroxide/package.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "A native SDR client for many radios, written in Rust, with native and web remote UI";
-    homepage = "https://github.com/dividebysandwich/sdroxide";
+    homepage = "https://sdroxide.com/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       nicoo
