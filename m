From: "Chahatpreet Singh" <c@chahat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vale: 3.13.0 -> 3.14.1
Date: Tue, 05 May 2026 04:26:39 +0000
Message-ID: <516733.patch.523d3df751bd@nixpkgs.nixlore.dev>
In-Reply-To: <516733@nixpkgs.nixlore.dev>
References: <516733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516733/commits/523d3df751bd37f090af43d5e8ec193588a76e58
X-GitHub-Login: singhc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of the version bumps that landed on master after 25.11 cut:
- vale: 3.13.0 -> 3.13.1 (#487651)
- vale: 3.13.1 -> 3.14.0 (#499450)
- vale: 3.14.0 -> 3.14.1 (#501876)

No breaking changes between these versions; 3.14.x adds tree-sitter
Java support and Dasel v3 support. The breaking Front Matter change
was in 3.11.0, already in stable.

Not-cherry-picked-because: consolidated three sequential version bumps into a single commit since stable was multiple versions behind master
---
 pkgs/by-name/va/vale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
index f0f37dac49c9..c91a81ebbf76 100644
--- a/pkgs/by-name/va/vale/package.nix
+++ b/pkgs/by-name/va/vale/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule rec {
   pname = "vale";
-  version = "3.13.0";
+  version = "3.14.1";
 
   subPackages = [ "cmd/vale" ];
 
@@ -19,10 +19,10 @@ buildGoModule rec {
     owner = "errata-ai";
     repo = "vale";
     tag = "v${version}";
-    hash = "sha256-eaJSQMDHtX997pPCTCF+1s653ojm+SBj+cZ9sZWqQWE=";
+    hash = "sha256-vzOUBqoD3zwPHDN8fWn+gEWU9+EDNO92uqI6ub2of9A=";
   };
 
-  vendorHash = "sha256-kGKrOmE3Qjh8JFWFJjAAH2Qc1e03p7x6/Bdf4+ItwOg=";
+  vendorHash = "sha256-jyDvC/UOqkZf8sgHl/jJ8dWPnWWmDIRJDSGgT0bWkb4=";
 
   ldflags = [
     "-s"
