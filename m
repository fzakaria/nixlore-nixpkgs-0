From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.10.08.01 -> 25.10.15.03
Date: Thu, 16 Oct 2025 07:59:37 +0000
Message-ID: <452511.patch.14d66accaf9a@nixpkgs.nixlore.dev>
In-Reply-To: <452511@nixpkgs.nixlore.dev>
References: <452511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452511/commits/14d66accaf9a13d3274d0cc46736f04482cab300
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index aba8ec9e5e94..b1d0936451a7 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.10.08.01";
-  buildId = "5216"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "25431d6ae3f3576790314d419d4f15a9b0752f48";
+  version = "25.10.15.03";
+  buildId = "5232"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "8810c6bd26354658d72eae4571184c00e91617a8";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-dt8KBxWNTld7IEp1BSysj8N3Mn/w0M92LTMZzx/bsyI=";
+    hash = "sha256-UG1W1jyjmaJ1xoaXP3WZT/G2Or9/3KAvWXBLiGFeEpo=";
   };
 
   nativeBuildInputs = [
