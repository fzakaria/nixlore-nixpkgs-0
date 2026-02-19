From: "Ralph Seichter" <github@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] stown: 1.2.0 -> 1.2.1
Date: Thu, 19 Feb 2026 22:53:55 +0000
Message-ID: <492288.patch.72bcbfbe3a31@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/72bcbfbe3a3157b24df7e619003f5bad809e1a83
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update by maintainer, manually triggered.

Signed-off-by: Ralph Seichter <github@seichter.de>
---
 pkgs/by-name/st/stown/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
index b4a5013a10f5..7c8458f61a50 100644
--- a/pkgs/by-name/st/stown/package.nix
+++ b/pkgs/by-name/st/stown/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "1.2.0";
+  version = "1.2.1";
 in
 python3Packages.buildPythonApplication {
   pname = "stown";
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication {
     owner = "rseichter";
     repo = "stown";
     tag = version;
-    hash = "sha256-iHeqmlo7be28ISJfPZ7GZC2gj2VVgt20ORnfYVToo0A=";
+    hash = "sha256-B3gNFVeMRvN+bqBNCBLU1YqjGVz9wCbHUknWTTU8S6A=";
   };
 
   build-system = [
