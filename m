From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] darwin.libiconv: 109.100.2 -> 113
Date: Mon, 04 May 2026 09:23:09 +0000
Message-ID: <516396.patch.23bc365e6114@nixpkgs.nixlore.dev>
In-Reply-To: <516396@nixpkgs.nixlore.dev>
References: <516396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516396/commits/23bc365e6114e32f59fbcdc13d09e864655870ba
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/libiconv/compare/libiconv-109.100.2...libiconv-113
---
 pkgs/os-specific/darwin/by-name/li/libiconv/package.nix | 2 +-
 pkgs/os-specific/darwin/sourceRelease/versions.json     | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libiconv/package.nix b/pkgs/os-specific/darwin/by-name/li/libiconv/package.nix
index be9b1e32d6d3..2a7a43b65662 100644
--- a/pkgs/os-specific/darwin/by-name/li/libiconv/package.nix
+++ b/pkgs/os-specific/darwin/by-name/li/libiconv/package.nix
@@ -18,7 +18,7 @@ mkAppleDerivation (finalAttrs: {
     "dev"
   ];
 
-  xcodeHash = "sha256-IiTqhEJIZ8JYjlpBS7ITwYlp8ndU6cehus9TIr+5LYM=";
+  xcodeHash = "sha256-fg5N+TcpyRnAf2ZKFEL0iJRy+QGs++Jmt6M3SV3oyfU=";
 
   patches = [
     # Use gperf to implement module loading statically by looking up the module functions in the static binary.
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index f6da22c54d6f..44d9d9ccd4ca 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -196,8 +196,8 @@
     "version": "40"
   },
   "libiconv": {
-    "hash": "sha256-50DC6LePtvdAh9FLa/esiwCUmYDxKofN6hCiv9+dmgQ=",
-    "version": "109.100.2"
+    "hash": "sha256-MboAwJvpO0ix7XsAuKUUxipv8ecxD2OjDgD5bQbygr8=",
+    "version": "113"
   },
   "libmalloc": {
     "hash": "sha256-FYWPf6UwDfmWtde2xW1EuBfygv43bvzGncKEMUHY3Qc=",
