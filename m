From: "Marin" <git@mar.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cliamp: 1.20.1 -> 1.21.2
Date: Tue, 17 Mar 2026 16:44:15 +0000
Message-ID: <500767.patch.114de079d2a7@nixpkgs.nixlore.dev>
In-Reply-To: <500767@nixpkgs.nixlore.dev>
References: <500767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500767/commits/114de079d2a7f1bfba76f60a7aa185d7e9f25216
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliamp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cliamp/package.nix b/pkgs/by-name/cl/cliamp/package.nix
index db3432b6a44b..092f4b662515 100644
--- a/pkgs/by-name/cl/cliamp/package.nix
+++ b/pkgs/by-name/cl/cliamp/package.nix
@@ -14,13 +14,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "cliamp";
-  version = "1.20.1";
+  version = "1.21.2";
 
   src = fetchFromGitHub {
     owner = "bjarneo";
     repo = "cliamp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jT9nc2oBsQxJfDgncdnf668IzkUsvXI2G8DZNGQcWr0=";
+    hash = "sha256-Bu1x6Kg8LUiNaD8BP7HTGlnBXLMhn5y6KkWoxWYyukw=";
   };
 
   vendorHash = "sha256-UMDCpfSGfvJmI+sImaFzgZpLNaLMgEnmGCqERwPokHM=";
