From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2025-10-27 -> 0-unstable-2025-10-30
Date: Fri, 31 Oct 2025 12:28:18 +0000
Message-ID: <457224.patch.208f47bbf864@nixpkgs.nixlore.dev>
In-Reply-To: <457224@nixpkgs.nixlore.dev>
References: <457224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457224/commits/208f47bbf864f4b31dd1f8d7f8742cfb6f43cb3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index 0d01d8291ccb..4b82ac879d6d 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,12 +21,12 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2025-10-27";
+  version = "0-unstable-2025-10-30";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "4630761f03d5a389d36c22bf685df107b43083a7";
-    hash = "sha256-hp90A/uSXS/RNn1HCCWF4Sv3X8AOtcCOk9DRv95epVc=";
+    rev = "7f9512777db72a1e89ba0880af7bc5467ee461bf";
+    hash = "sha256-ptx9JA/uyH05r/NvgtK4ppifOiW/zjl7Bsy7vgBYkjI=";
     fetchSubmodules = true;
   };
 
