From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keym: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 15:04:46 +0000
Message-ID: <570180.patch.e6c60b8b2a65@nixpkgs.nixlore.dev>
In-Reply-To: <570180@nixpkgs.nixlore.dev>
References: <570180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570180/commits/e6c60b8b2a65bc6c6bf5b8c92a4425f40a6ec85d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/ke/keym/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/keym/package.nix b/pkgs/by-name/ke/keym/package.nix
index 4e9c12b4b39f..35027b138b5e 100644
--- a/pkgs/by-name/ke/keym/package.nix
+++ b/pkgs/by-name/ke/keym/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "keym";
-  version = "unstable-2022-07-10";
+  version = "0-unstable-2022-06-10";
 
   src = fetchFromGitHub {
     owner = "cwkx";
