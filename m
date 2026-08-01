From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] projecteur: fix hash
Date: Sat, 01 Aug 2026 18:42:55 +0000
Message-ID: <548162.patch.ae4f0e4e31d5@nixpkgs.nixlore.dev>
In-Reply-To: <548162@nixpkgs.nixlore.dev>
References: <548162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548162/commits/ae4f0e4e31d50ce76646f7a8391df8b3f129afef
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/projecteur/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/projecteur/package.nix b/pkgs/by-name/pr/projecteur/package.nix
index 6fbdace61139..4566e599b81f 100644
--- a/pkgs/by-name/pr/projecteur/package.nix
+++ b/pkgs/by-name/pr/projecteur/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "Projecteur";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = false;
-    hash = "sha256-F7o93rBjrDTmArTIz8RB/uGBOYE6ny/U7ppk+jEhM5A=";
+    hash = "sha256-4g0h46kKOyk7r0bF9l4T28NAE/NEjtYjdPfLZUsGK/M=";
   };
 
   buildInputs = [
