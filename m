From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig-zlint: 0.9.1 -> 0.10.0
Date: Mon, 30 Nov 2026 04:16:15 +0000
Message-ID: <595367.patch.2f1281c7caea@nixpkgs.nixlore.dev>
In-Reply-To: <595367@nixpkgs.nixlore.dev>
References: <595367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595367/commits/2f1281c7caeae87d01b7700c27b19a6e179d2932
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/zi/zig-zlint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zig-zlint/package.nix b/pkgs/by-name/zi/zig-zlint/package.nix
index 72db54a53452..cbb4a67158cf 100644
--- a/pkgs/by-name/zi/zig-zlint/package.nix
+++ b/pkgs/by-name/zi/zig-zlint/package.nix
@@ -11,7 +11,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zig-zlint";
-  version = "0.9.1";
+  version = "0.10.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DonIsaac";
     repo = "zlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EUTShGGp1M4ZckLgQJSXzGJQqFMx2r4zwt+mkRIPzPE=";
+    hash = "sha256-pf3FsQnwS6tniwzXxr9gnKwoVgfgzSGic11mkxYFJs8=";
   };
 
   zigDeps = zig.fetchDeps {
