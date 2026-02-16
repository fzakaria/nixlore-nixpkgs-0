From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typescript-go: 0-unstable-2026-02-15 -> 0-unstable-2026-04-08
Date: Mon, 16 Feb 2026 04:34:03 +0000
Message-ID: <490934.patch.d8a6246679c8@nixpkgs.nixlore.dev>
In-Reply-To: <490934@nixpkgs.nixlore.dev>
References: <490934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490934/commits/d8a6246679c8d9dd1f5c3ab5d7fbe66da7df952a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/typescript-go/compare/4b301b2d3a6c626d0c932b6db182c63d9a98505e...2a5e1cf9fe2261f2ad56871a6d2ed12d6ac34083
---
 pkgs/by-name/ty/typescript-go/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 9ff474562a92..510084be1b3f 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -15,17 +15,17 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2026-02-15";
+  version = "0-unstable-2026-04-08";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "4b301b2d3a6c626d0c932b6db182c63d9a98505e";
-    hash = "sha256-IhK12tLjm2eTDcqsrX37lGssSieZgPNGao0w1DfduZ4=";
+    rev = "2a5e1cf9fe2261f2ad56871a6d2ed12d6ac34083";
+    hash = "sha256-vG53leoltVF7jXnf7AJRUIkbytqsqheoKG7bt7oB/h4=";
     fetchSubmodules = false;
   };
 
-  vendorHash = "sha256-QNKXJ9HA8WlLlTxflLt0a/Y2Lt8NG1AnNmBOESYFyRI=";
+  vendorHash = "sha256-YmKVn9fc7dKMBiXnutI15mg/BFCyvyXntr7QaxJ7qU8=";
 
   ldflags = [
     "-s"
