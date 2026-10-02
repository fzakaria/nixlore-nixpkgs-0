From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse, clickhouse-lts: switch to llvmPackages_22
Date: Fri, 02 Oct 2026 14:59:39 +0000
Message-ID: <569474.patch.e2c8b3970303@nixpkgs.nixlore.dev>
In-Reply-To: <569474@nixpkgs.nixlore.dev>
References: <569474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569474/commits/e2c8b3970303ead896b124473a9e6762744f03cf
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index ec64d528972a..b1bf61bf8b46 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -8,7 +8,7 @@
 {
   lib,
   stdenv,
-  llvmPackages_21,
+  llvmPackages_22,
   fetchFromGitHub,
   fetchpatch,
   cmake,
@@ -31,7 +31,7 @@
   versionCheckHook,
 }:
 let
-  llvmPackages = llvmPackages_21;
+  llvmPackages = llvmPackages_22;
   llvmStdenv = llvmPackages.stdenv;
 in
 llvmStdenv.mkDerivation (finalAttrs: {
