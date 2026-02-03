From: "Daniel Laguna" <labellson@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paisa: 0.7.3 -> 0.7.4
Date: Tue, 03 Feb 2026 09:08:55 +0000
Message-ID: <486506.patch.8d8a8c1c6f32@nixpkgs.nixlore.dev>
In-Reply-To: <486506@nixpkgs.nixlore.dev>
References: <486506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486506/commits/8d8a8c1c6f3244be5a9764fa5450596aaa44a5db
X-GitHub-Login: labellson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ananthakumaran/paisa/blob/master/CHANGELOG.md
---
 pkgs/by-name/pa/paisa/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/paisa/package.nix b/pkgs/by-name/pa/paisa/package.nix
index 20a06bdae864..5accc9c82040 100644
--- a/pkgs/by-name/pa/paisa/package.nix
+++ b/pkgs/by-name/pa/paisa/package.nix
@@ -26,23 +26,23 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "paisa";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "ananthakumaran";
     repo = "paisa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nJpyqEOlXNvnMvheWtfUMARBgQRk8TpXHyVsXDxJ3oo=";
+    hash = "sha256-GuD0X1Im8pc8arVX/c2KMBZwp/yXyaqPnRObvPe4G5c=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-KnHJ6+aMahTeNdbRcRAgBERGVYen/tM/tDcFI/NyLdE=";
+  vendorHash = "sha256-5jrxI+zSKbopGs5GmGVyqQcMHNZJbCsiFEH/LPXWxpk=";
   frontend = buildNpmPackage' {
     pname = "paisa-frontend";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-8LPW9pcipVMWuZ4wOlpAOaRdT5o1gom39gqcfmhY1eE=";
+    npmDepsHash = "sha256-86LvGTSs2PaxrYMGaU7yOUGiAMZY1MfFIexpYVNwvZ8=";
 
     buildInputs = [
       # needed for building node-canvas from source which is a dependency of
