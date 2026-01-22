From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ropebwt2: use pname instead of name
Date: Thu, 22 Jan 2026 08:38:45 +0000
Message-ID: <482613.patch.ec3a7bc9ad2a@nixpkgs.nixlore.dev>
In-Reply-To: <482613@nixpkgs.nixlore.dev>
References: <482613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482613/commits/ec3a7bc9ad2a37e4c6b9575ed9e4ac0c3a63eeba
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/ropebwt2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
index 3ef831907e7d..085a2c92374f 100644
--- a/pkgs/by-name/ro/ropebwt2/package.nix
+++ b/pkgs/by-name/ro/ropebwt2/package.nix
@@ -5,7 +5,7 @@
   zlib,
 }:
 stdenv.mkDerivation {
-  name = "ropebwt2";
+  pname = "ropebwt2";
   version = "0-unstable-2021-02-01";
   src = fetchFromGitHub {
     owner = "lh3";
