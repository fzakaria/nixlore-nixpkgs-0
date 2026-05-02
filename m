From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millipixels: 0.23.0 -> 0.24.0
Date: Sat, 02 May 2026 21:01:01 +0000
Message-ID: <515967.patch.f52f0e36ffca@nixpkgs.nixlore.dev>
In-Reply-To: <515967@nixpkgs.nixlore.dev>
References: <515967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515967/commits/f52f0e36ffcad657ee752402a1bc1c24ed394908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/millipixels/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/millipixels/package.nix b/pkgs/by-name/mi/millipixels/package.nix
index 6ad3acff6c8a..5a0b8e17c038 100644
--- a/pkgs/by-name/mi/millipixels/package.nix
+++ b/pkgs/by-name/mi/millipixels/package.nix
@@ -26,14 +26,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "millipixels";
-  version = "0.23.0";
+  version = "0.24.0";
 
   src = fetchFromGitLab {
     owner = "Librem5";
     repo = "millipixels";
     rev = "v${finalAttrs.version}";
     domain = "source.puri.sm";
-    hash = "sha256-Sj14t6LeZWNONcgrwJxN4J1/85m1SLgmmcRnHQUULHI=";
+    hash = "sha256-SpxfMGy1s1v0PfHeXlkD/QN/naX8DPwIE0thdN49BTY=";
   };
   patches = [
     # fix for https://source.puri.sm/Librem5/millipixels/-/issues/87, can be removed with the next release (if there ever will be one)
