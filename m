From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 25.10.15.03 -> 25.10.25.02
Date: Tue, 28 Oct 2025 06:43:00 +0000
Message-ID: <456384.patch.21ff5b82231f@nixpkgs.nixlore.dev>
In-Reply-To: <456384@nixpkgs.nixlore.dev>
References: <456384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456384/commits/21ff5b82231f4d80b5e757f3dfb0f155a700dde0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index b1d0936451a7..4845f0abbc9e 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -31,9 +31,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "25.10.15.03";
-  buildId = "5232"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "8810c6bd26354658d72eae4571184c00e91617a8";
+  version = "25.10.25.02";
+  buildId = "5257"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "026231884815cdda170157b8006852a10c2bd361";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -44,7 +44,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-UG1W1jyjmaJ1xoaXP3WZT/G2Or9/3KAvWXBLiGFeEpo=";
+    hash = "sha256-YfFRi8vWGLJcXrVvYRfokgdFXSys3lRZDK6ggAxxllA=";
   };
 
   nativeBuildInputs = [
