From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokieli: 0-unstable-2026-02-21 -> 0-unstable-2026-03-01
Date: Mon, 02 Mar 2026 07:27:52 +0000
Message-ID: <495728.patch.a3cc2722821c@nixpkgs.nixlore.dev>
In-Reply-To: <495728@nixpkgs.nixlore.dev>
References: <495728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495728/commits/a3cc2722821ce8c2393b7937f2f7ad4f80930517
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 6e8ed0a9d076..5660e4e4b39f 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dokieli";
-  version = "0-unstable-2026-02-21";
+  version = "0-unstable-2026-03-01";
 
   src = fetchFromGitHub {
     owner = "dokieli";
     repo = "dokieli";
-    rev = "6642119c67d1e202998d4e3fa12d06f672307bcb";
-    hash = "sha256-nzWPflazU0ZgQwYFivvbjuMtQ/6JHFwBlmkPPfdLAcI=";
+    rev = "85f9e08e41ffd815db39b1524bf880cbb5775a66";
+    hash = "sha256-EexIbwtENincgdzzbvNVq/dbJKly0uJGoXDT7G/3/Gs=";
   };
 
   missingHashes = ./missing-hashes.json;
