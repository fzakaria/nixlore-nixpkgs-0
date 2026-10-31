From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lnd: 0.20.6-beta -> 0.20.7-beta
Date: Sat, 31 Oct 2026 06:30:27 +0000
Message-ID: <581281.patch.6e078d0738d6@nixpkgs.nixlore.dev>
In-Reply-To: <581281@nixpkgs.nixlore.dev>
References: <581281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581281/commits/6e078d0738d6ce7fc236ca946f6e5cf2a6612dda
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the maintained 0.20 release line for NixOS 26.05.

Release notes:
https://github.com/lightningnetwork/lnd/blob/v0.20.7-beta/docs/release-notes/release-notes-0.20.7.md

Not-cherry-picked-because: master already packages LND 0.21.5-beta; this updates the maintained 0.20 release line for NixOS 26.05.
---
 pkgs/by-name/ln/lnd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 540e3cadda2f..217ee4eec18f 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -23,13 +23,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "lnd";
-  version = "0.20.6-beta";
+  version = "0.20.7-beta";
 
   src = fetchFromGitHub {
     owner = "lightningnetwork";
     repo = "lnd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-O2c2zJDP3IDq6e+C/2UGizioeLWt9tjAEc1YkbKPTqQ=";
+    hash = "sha256-x4QnQoiFvF1vHYM1eSGvJd6PMLWo2n5FkeOnZNBhIeM=";
   };
 
   vendorHash = "sha256-CBOazXJYeqaTiOvEQYDVEl4rEATQcT3t8czteIARctM=";
