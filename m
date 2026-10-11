From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crack-hash: 1.1.0-unstable-2025-12-31 -> 1.2.0
Date: Sun, 11 Oct 2026 17:32:03 +0000
Message-ID: <572896.patch.bed5e4184a14@nixpkgs.nixlore.dev>
In-Reply-To: <572896@nixpkgs.nixlore.dev>
References: <572896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572896/commits/bed5e4184a14cb4accb1bebe927b8c7b9f1db3b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crack-hash/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cr/crack-hash/package.nix b/pkgs/by-name/cr/crack-hash/package.nix
index d679acbe52e8..c4f14eead7d7 100644
--- a/pkgs/by-name/cr/crack-hash/package.nix
+++ b/pkgs/by-name/cr/crack-hash/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "crack-hash";
-  version = "1.1.0-unstable-2025-12-31";
+  version = "1.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
