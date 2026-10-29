From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] lnd: 0.20.1-beta -> 0.20.5-beta
Date: Thu, 29 Oct 2026 01:02:22 +0000
Message-ID: <580329.patch.d589780759e1@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/d589780759e1e5d402a50cff7ab6c6a4da09cd80
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the maintained 0.20 release line for NixOS 26.05. This includes
fixes for daemon panics, peer-controlled resource exhaustion, stuck HTLCs,
unnecessary force closes, and wallet funding deadlocks.

Release notes:
https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.2.md
https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.3.md
https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.4.md
https://github.com/lightningnetwork/lnd/blob/v0.20.5-beta/docs/release-notes/release-notes-0.20.5.md

Not-cherry-picked-because: master already packages LND 0.21.4-beta; this updates the maintained 0.20 release line for NixOS 26.05.
---
 pkgs/by-name/ln/lnd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 66d513e4df43..38495c3f45a1 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -23,16 +23,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.20.1-beta";
+  version = "0.20.5-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EHyyUleCKLEAnYNH7+PYwE/uTz445EQmtfosFxf10wU=";
+    hash = "sha256-D716hYAsl11JwJP2+IeL43J2u4w3JZXhoNRRooujUEg=";
   };
 
-  vendorHash = "sha256-jF/yQE0xH0MFKI7CCGHy/HFzp6tgTM5T/MP2uB62vKk=";
+  vendorHash = "sha256-eLYXXD3CLjH/8X8QiIAk2paA72US35dfT6oggc6yA84=";
 
   subPackages = [
     "cmd/lncli"
