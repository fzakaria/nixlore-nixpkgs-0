From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mint-l-theme: 2.0.4 -> 2.0.5
Date: Wed, 24 Dec 2025 15:31:58 +0000
Message-ID: <473877.patch.11d09ed053e9@nixpkgs.nixlore.dev>
In-Reply-To: <473877@nixpkgs.nixlore.dev>
References: <473877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473877/commits/11d09ed053e978bf6887ca2da7e6dbc9532cc409
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-l-theme/compare/2.0.4...112daa4f76ccef08a9c4e3b107957ff862429516
---
 pkgs/by-name/mi/mint-l-theme/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mint-l-theme/package.nix b/pkgs/by-name/mi/mint-l-theme/package.nix
index fb0088632f1c..a0c89e8f9484 100644
--- a/pkgs/by-name/mi/mint-l-theme/package.nix
+++ b/pkgs/by-name/mi/mint-l-theme/package.nix
@@ -6,15 +6,16 @@
   python3Packages,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation {
   pname = "mint-l-theme";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-l-theme";
-    rev = version;
-    hash = "sha256-jrNVeeqOBDf77Lz68qyjHllA4C3PQRySYQH7Sva2UHU=";
+    # They don't really do tags, this is just a named commit.
+    rev = "112daa4f76ccef08a9c4e3b107957ff862429516";
+    hash = "sha256-Y6rPrEG+Gh2V+TbLDTqVgPSYQMBXWKacYrS1FMzmQVo=";
   };
 
   nativeBuildInputs = [
