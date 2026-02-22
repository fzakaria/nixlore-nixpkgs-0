From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: 2.3.2 -> 2.4.5
Date: Sun, 22 Feb 2026 09:40:58 +0000
Message-ID: <492984.patch.a16079d27906@nixpkgs.nixlore.dev>
In-Reply-To: <492984@nixpkgs.nixlore.dev>
References: <492984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492984/commits/a16079d27906f1938cab0ddc36362260a0d275d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 0c405a7c3b3b..9aac037144a0 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "moon";
-  version = "2.3.2";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "moonrepo";
     repo = "moon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nc3J6s6+Go73lOnveH7agT80y9PVqLZw+x22vvi2mcg=";
+    hash = "sha256-K4hX3+EdSgOdT1xlCP9zAUBaZfmGwgJphB3v/zGsDS0=";
   };
 
-  cargoHash = "sha256-+pmn9+7VNQyggoTmlhZ7s9vTnhSDWp5rqnFFbyLAfMk=";
+  cargoHash = "sha256-bmFDb0lKA827ruiwSE/sxiuiX4ynkofe2UxdFw0A6Ng=";
 
   env = {
     RUSTFLAGS = "-C strip=symbols";
