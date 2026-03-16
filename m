From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] aws-crt-cpp: 0.34.3 -> 0.37.4
Date: Mon, 16 Mar 2026 21:13:16 +0000
Message-ID: <500516.patch.3057aa79d28b@nixpkgs.nixlore.dev>
In-Reply-To: <500516@nixpkgs.nixlore.dev>
References: <500516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500516/commits/3057aa79d28b485b9be32f8503693725d4e296e4
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/awslabs/aws-crt-cpp/compare/v0.34.3...v0.37.4
---
 pkgs/by-name/aw/aws-crt-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-crt-cpp/package.nix b/pkgs/by-name/aw/aws-crt-cpp/package.nix
index d7b41258fc23..aa1867d36c28 100644
--- a/pkgs/by-name/aw/aws-crt-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-crt-cpp/package.nix
@@ -20,7 +20,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-crt-cpp";
   # nixpkgs-update: no auto update
-  version = "0.34.3";
+  version = "0.37.4";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "awslabs";
     repo = "aws-crt-cpp";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jKmIsWAzxnfsNgHavR6crhIQXVJq/PbQgaj4KVGrMP0=";
+    sha256 = "sha256-NwENrU4sfhDjrXfXqe24gjiWFCtIfUWde5wg19cUUT8=";
   };
 
   postPatch = ''
