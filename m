From: "Arthur Ficial" <arti.ficial@fullstackoptimization.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] apfel-llm: 1.0.5 -> 1.3.3
Date: Tue, 05 May 2026 21:26:43 +0000
Message-ID: <517031.patch.2fb679a547c7@nixpkgs.nixlore.dev>
In-Reply-To: <517031@nixpkgs.nixlore.dev>
References: <517031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517031/commits/2fb679a547c74c84a68eb92caffb9e071cba4c78
X-GitHub-Login: Arthur-Ficial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apfel-llm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
index 17429d03f1c6..79858b0a705d 100644
--- a/pkgs/by-name/ap/apfel-llm/package.nix
+++ b/pkgs/by-name/ap/apfel-llm/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apfel-llm";
-  version = "1.0.5";
+  version = "1.3.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Building from source requires swift 6.3.0 while nixpkgs only has 5.10.1
   src = fetchurl {
     url = "https://github.com/Arthur-Ficial/apfel/releases/download/v${finalAttrs.version}/apfel-${finalAttrs.version}-arm64-macos.tar.gz";
-    hash = "sha256-etEOYkYVPm08SRE3nuKcDigS7lCkUUgMacOl/sLv/1A=";
+    hash = "sha256-C3jxaktDW2EuqGFqZPQjO81fzpRac7vZTyINjOMHdeo=";
   };
 
   sourceRoot = ".";
@@ -50,4 +50,4 @@ stdenv.mkDerivation (finalAttrs: {
       lib.sourceTypes.binaryNativeCode
     ];
   };
-})
+})
\ No newline at end of file
