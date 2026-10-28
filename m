From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.20.5-beta -> 0.20.6-beta
Date: Wed, 28 Oct 2026 18:33:01 +0000
Message-ID: <580181.patch.82a9931a59d2@nixpkgs.nixlore.dev>
In-Reply-To: <580181@nixpkgs.nixlore.dev>
References: <580181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580181/commits/82a9931a59d2bbf66bbd8a17e4ee45cde6f0b752
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the maintained 0.20 release line for NixOS 26.05.

Release notes:
https://github.com/lightningnetwork/lnd/blob/v0.20.6-beta/docs/release-notes/release-notes-0.20.6.md

Not-cherry-picked-because: master already packages LND 0.21.4-beta; this updates the maintained 0.20 release line for NixOS 26.05.
---
 pkgs/by-name/ln/lnd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 38495c3f45a1..540e3cadda2f 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -23,16 +23,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.20.5-beta";
+  version = "0.20.6-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-D716hYAsl11JwJP2+IeL43J2u4w3JZXhoNRRooujUEg=";
+    hash = "sha256-O2c2zJDP3IDq6e+C/2UGizioeLWt9tjAEc1YkbKPTqQ=";
   };
 
-  vendorHash = "sha256-eLYXXD3CLjH/8X8QiIAk2paA72US35dfT6oggc6yA84=";
+  vendorHash = "sha256-CBOazXJYeqaTiOvEQYDVEl4rEATQcT3t8czteIARctM=";
 
   subPackages = [
     "cmd/lncli"
