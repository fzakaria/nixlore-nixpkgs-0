From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] release-staging: remove unused argument
Date: Mon, 10 Nov 2025 01:08:32 +0000
Message-ID: <460211.patch.a2a32e3b7140@nixpkgs.nixlore.dev>
In-Reply-To: <460211@nixpkgs.nixlore.dev>
References: <460211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460211/commits/a2a32e3b71407303a014f0a1408f8642d597c26d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-staging.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
index 3782c2c3d0c1..9099b378cd15 100644
--- a/pkgs/top-level/release-staging.nix
+++ b/pkgs/top-level/release-staging.nix
@@ -5,12 +5,6 @@
 # early and make bisection less painful.
 
 {
-  nixpkgs ? {
-    outPath = (import ../../lib).cleanSource ../..;
-    revCount = 1234;
-    shortRev = "abcdef";
-    revision = "0000000000000000000000000000000000000000";
-  },
   # The platform doubles for which we build Nixpkgs.
   supportedSystems ? [
     "x86_64-linux"
