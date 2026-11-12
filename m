From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.20.7-beta -> 0.20.8-beta
Date: Thu, 12 Nov 2026 05:30:56 +0000
Message-ID: <587030.patch.5b4eba5f58e2@nixpkgs.nixlore.dev>
In-Reply-To: <587030@nixpkgs.nixlore.dev>
References: <587030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587030/commits/5b4eba5f58e2712f0512ed91450b179fcbd01d58
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the maintained 0.20 release line for NixOS 26.05.

Release notes:
https://github.com/lightningnetwork/lnd/blob/v0.20.8-beta/docs/release-notes/release-notes-0.20.8.md

Not-cherry-picked-because: master already packages LND 0.21.x; this updates the maintained 0.20 release line for NixOS 26.05.
---
 pkgs/by-name/ln/lnd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 217ee4eec18f..d04f42259fc2 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -23,16 +23,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.20.7-beta";
+  version = "0.20.8-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-x4QnQoiFvF1vHYM1eSGvJd6PMLWo2n5FkeOnZNBhIeM=";
+    hash = "sha256-UUnJ4Z6Pb0PrO0ZFNcRhJllZiS1jpIXgB5Hsxge5drs=";
   };
 
-  vendorHash = "sha256-CBOazXJYeqaTiOvEQYDVEl4rEATQcT3t8czteIARctM=";
+  vendorHash = "sha256-yCAOi4ne9ws/v8DVwgyL+hYEozE4vc8VvYtBU6rY5W8=";
 
   subPackages = [
     "cmd/lncli"
