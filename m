From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] canard: 0.0.2-unstable-2024-04-22 -> 0.0.2
Date: Tue, 25 Aug 2026 16:35:03 +0000
Message-ID: <556452.patch.37a5211eefea@nixpkgs.nixlore.dev>
In-Reply-To: <556452@nixpkgs.nixlore.dev>
References: <556452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556452/commits/37a5211eefea22b3b689ac838594cca167a288fc
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/canard/package.nix b/pkgs/by-name/ca/canard/package.nix
index 845d18b84bfc..df315529c115 100644
--- a/pkgs/by-name/ca/canard/package.nix
+++ b/pkgs/by-name/ca/canard/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "canard";
-  version = "0.0.2-unstable-2024-04-22";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "mrusme";
