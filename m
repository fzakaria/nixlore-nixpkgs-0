From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argononed: 0.4.1-unstable-2025-12-26 -> 0.1.6
Date: Mon, 24 Aug 2026 09:31:39 +0000
Message-ID: <556002.patch.9f3c57512e73@nixpkgs.nixlore.dev>
In-Reply-To: <556002@nixpkgs.nixlore.dev>
References: <556002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556002/commits/9f3c57512e7383d5d799deaed4211f641bca3025
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argononed/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argononed/package.nix b/pkgs/by-name/ar/argononed/package.nix
index 3d3325719284..b3dc3b5208e6 100644
--- a/pkgs/by-name/ar/argononed/package.nix
+++ b/pkgs/by-name/ar/argononed/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation {
   pname = "argononed";
-  version = "0.4.1-unstable-2025-12-26";
+  version = "0.1.6";
 
   src = fetchFromGitLab {
     owner = "DarkElvenAngel";
