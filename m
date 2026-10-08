From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.09.27.01 -> 26.10.03.03
Date: Thu, 08 Oct 2026 02:53:04 +0000
Message-ID: <571596.patch.117f2e8c4e27@nixpkgs.nixlore.dev>
In-Reply-To: <571596@nixpkgs.nixlore.dev>
References: <571596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571596/commits/117f2e8c4e27bc95f8404a6d8082162a9159a356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index bc6eb851361b..af879e4d5fcc 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.09.27.01";
-  buildId = "5915"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "1c0163a5b03708cee1fc5d53d5e9869ad9e14f22";
+  version = "26.10.03.03";
+  buildId = "5921"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "9324c1098132ccba752a466c924481be39ea6965";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-fVyhX2A/aBDUq/jdkkocM5XkLBk12ZoBrMKDOOzL+/0=";
+    hash = "sha256-+8Hd7oPPWQVdTNR8K6SU2BfqRYl8w1kCE6Fww30cf7A=";
   };
 
   nativeBuildInputs = [
