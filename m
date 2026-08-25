From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-embassy: 0.3.4 -> 0.3.6
Date: Tue, 25 Aug 2026 16:57:10 +0000
Message-ID: <556457.patch.5514c175a98e@nixpkgs.nixlore.dev>
In-Reply-To: <556457@nixpkgs.nixlore.dev>
References: <556457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556457/commits/5514c175a98ef9881a685860653e5318025cf4c8
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-embassy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-embassy/package.nix b/pkgs/by-name/ca/cargo-embassy/package.nix
index 7ada1b7a0330..9a3621cb0144 100644
--- a/pkgs/by-name/ca/cargo-embassy/package.nix
+++ b/pkgs/by-name/ca/cargo-embassy/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cargo-embassy";
-  version = "0.3.4";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "adinack";
