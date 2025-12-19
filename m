From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] prisma-engines_6, prisma-engines_7: remove unused `protobuf`
Date: Fri, 19 Dec 2025 13:19:30 +0000
Message-ID: <472380.patch.37bba76c4447@nixpkgs.nixlore.dev>
In-Reply-To: <472380@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380/commits/37bba76c4447543beb0f764b4a433ab9d9d135cd
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-engines_6/package.nix | 4 ----
 pkgs/by-name/pr/prisma-engines_7/package.nix | 4 ----
 2 files changed, 8 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
index fad8f70a5ec2..555be469683f 100644
--- a/pkgs/by-name/pr/prisma-engines_6/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_6/package.nix
@@ -3,7 +3,6 @@
   lib,
   openssl,
   pkg-config,
-  protobuf,
   rustPlatform,
   stdenv,
 }:
@@ -35,9 +34,6 @@ rustPlatform.buildRustPackage rec {
     export OPENSSL_DIR=${lib.getDev openssl}
     export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
 
-    export PROTOC=${protobuf}/bin/protoc
-    export PROTOC_INCLUDE="${protobuf}/include";
-
     export SQLITE_MAX_VARIABLE_NUMBER=250000
     export SQLITE_MAX_EXPR_DEPTH=10000
 
diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index 38fb086cc11f..cd6e290704d9 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -3,7 +3,6 @@
   lib,
   openssl,
   pkg-config,
-  protobuf,
   rustPlatform,
 }:
 
@@ -34,9 +33,6 @@ rustPlatform.buildRustPackage rec {
     export OPENSSL_DIR=${lib.getDev openssl}
     export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
 
-    export PROTOC=${protobuf}/bin/protoc
-    export PROTOC_INCLUDE="${protobuf}/include";
-
     export SQLITE_MAX_VARIABLE_NUMBER=250000
     export SQLITE_MAX_EXPR_DEPTH=10000
 
