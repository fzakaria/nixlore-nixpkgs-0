From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openseachest: 25.05.3 -> 26.03.2
Date: Sat, 07 Mar 2026 00:39:33 +0000
Message-ID: <497409.patch.1a245e29f4ce@nixpkgs.nixlore.dev>
In-Reply-To: <497409@nixpkgs.nixlore.dev>
References: <497409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497409/commits/1a245e29f4ce0593e910d4caa0cc3d0c804c742c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openseachest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openseachest/package.nix b/pkgs/by-name/op/openseachest/package.nix
index 812e965a8dd6..3bfb6a215571 100644
--- a/pkgs/by-name/op/openseachest/package.nix
+++ b/pkgs/by-name/op/openseachest/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openseachest";
-  version = "25.05.3";
+  version = "26.03.2";
 
   src = fetchFromGitHub {
     owner = "Seagate";
     repo = "openSeaChest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-huhdRF2K1AEDRX6Jyz8a/OpUEKFmH+FLNr5KHM/4Sk4=";
+    hash = "sha256-wCuHiYlmZodJdyFJSTANL1TfUhENrSSQ72hMGo7VQrc=";
     fetchSubmodules = true;
   };
 
