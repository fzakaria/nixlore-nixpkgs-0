From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leetcode-cli: 0.5.5 -> 0.5.6
Date: Wed, 02 Dec 2026 15:39:48 +0000
Message-ID: <596676.patch.a45083163567@nixpkgs.nixlore.dev>
In-Reply-To: <596676@nixpkgs.nixlore.dev>
References: <596676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596676/commits/a450831635677743a55d8514f1571a4dedd0a752
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leetcode-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/leetcode-cli/package.nix b/pkgs/by-name/le/leetcode-cli/package.nix
index 10c719fd5766..d7750f798d08 100644
--- a/pkgs/by-name/le/leetcode-cli/package.nix
+++ b/pkgs/by-name/le/leetcode-cli/package.nix
@@ -14,14 +14,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "leetcode-cli";
-  version = "0.5.5";
+  version = "0.5.6";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-aBmgZh25ZGffMTlhvNbjBlKofEJ1+WyhkgOQ7m8Nv8Q=";
+    hash = "sha256-WKwkfmd9h/rRMTVwyyJdyxmGiHx3aCgE6AwxXpmOsLc=";
   };
 
-  cargoHash = "sha256-O4UStE3Iej2HDusXbxVCBfIVtCQ2l0ifMWb6itbnbLU=";
+  cargoHash = "sha256-5q6kJolnV4UcmjfTh3zncEHMiOcsQFhKl1wo2d4oC5k=";
 
   nativeBuildInputs = [
     installShellFiles
