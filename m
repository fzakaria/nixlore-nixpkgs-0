From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conjure-tor: 0-unstable-2024-11-11 -> 0-unstable-2026-01-13
Date: Sun, 09 Aug 2026 13:59:29 +0000
Message-ID: <550799.patch.153c040fe47d@nixpkgs.nixlore.dev>
In-Reply-To: <550799@nixpkgs.nixlore.dev>
References: <550799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550799/commits/153c040fe47d9e7b686bc402d9b5925cbb69d579
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conjure-tor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/conjure-tor/package.nix b/pkgs/by-name/co/conjure-tor/package.nix
index 98794f2791c8..f60265eda626 100644
--- a/pkgs/by-name/co/conjure-tor/package.nix
+++ b/pkgs/by-name/co/conjure-tor/package.nix
@@ -6,17 +6,17 @@
 }:
 buildGoModule {
   pname = "conjure-tor";
-  version = "0-unstable-2024-11-11";
+  version = "0-unstable-2026-01-13";
 
   src = fetchFromGitLab {
     domain = "gitlab.torproject.org";
     owner = "tpo";
     repo = "anti-censorship/pluggable-transports/conjure";
-    rev = "a773daab19928f37caf2ec4181f0da2e0d20d35a";
-    hash = "sha256-WC9QEgwhu7ynf2p8SXzMf8JNp6ZzF4S9Lk2SjUWj2lU=";
+    rev = "0090962226b82aa4a8fc38506f9b98de67d0781e";
+    hash = "sha256-WGyzoc03QqPtLiZrUMCRMlPNm6JVSOnZv2a8KeZt7P4=";
   };
 
-  vendorHash = "sha256-vdcpNYa2gjacK0DMQ6VP9kX6f10JOHn8+Wr1Ql+lI7o=";
+  vendorHash = "sha256-6m/qNRrbWMREdDK/VpDAILynplyzbicdplxDrcTipSc=";
 
   passthru.updateScript = nix-update-script { };
 
