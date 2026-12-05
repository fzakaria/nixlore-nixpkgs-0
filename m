From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbedtls_4: 4.2.0 -> 4.3.0
Date: Sat, 05 Dec 2026 20:20:56 +0000
Message-ID: <598090.patch.23807e2c4b7d@nixpkgs.nixlore.dev>
In-Reply-To: <598090@nixpkgs.nixlore.dev>
References: <598090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598090/commits/23807e2c4b7d77c40b3889bf4d11fd1bfc36f3a3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mb/mbedtls/4.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mb/mbedtls/4.nix b/pkgs/by-name/mb/mbedtls/4.nix
index 82e5db2fd732..1b335c0cda36 100644
--- a/pkgs/by-name/mb/mbedtls/4.nix
+++ b/pkgs/by-name/mb/mbedtls/4.nix
@@ -5,8 +5,8 @@
 }:
 
 callPackage ./generic.nix {
-  version = "4.2.0";
-  hash = "sha256-Xz5W5zYPNlASPyc1/Sz2O1LONdxpUkg1hgzKdax/3ag=";
+  version = "4.3.0";
+  hash = "sha256-RcBjRPtRdEXh4kBzA5NMqyZ/tepvTVs2ODK85PRxSMA=";
 
   patches = [
     # Fixes the build with GCC 14 on aarch64.
