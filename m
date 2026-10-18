From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olympus-unwrapped: 26.10.03.03 -> 26.10.18.03
Date: Sun, 18 Oct 2026 23:52:42 +0000
Message-ID: <575800.patch.b7f708a34aae@nixpkgs.nixlore.dev>
In-Reply-To: <575800@nixpkgs.nixlore.dev>
References: <575800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575800/commits/b7f708a34aae9ea07dfed9a30811b7d57b49e9eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olympus-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ol/olympus-unwrapped/package.nix b/pkgs/by-name/ol/olympus-unwrapped/package.nix
index af879e4d5fcc..4127be2ebe93 100644
--- a/pkgs/by-name/ol/olympus-unwrapped/package.nix
+++ b/pkgs/by-name/ol/olympus-unwrapped/package.nix
@@ -22,9 +22,9 @@ let
 
   phome = "$out/lib/olympus";
   # The following variables are to be updated by the update script.
-  version = "26.10.03.03";
-  buildId = "5921"; # IMPORTANT: This line is matched with regex in update.sh.
-  rev = "9324c1098132ccba752a466c924481be39ea6965";
+  version = "26.10.18.03";
+  buildId = "5949"; # IMPORTANT: This line is matched with regex in update.sh.
+  rev = "7d5b84c35b7ab4bce5d09daa1c043cc9767598ee";
 in
 buildDotnetModule {
   pname = "olympus-unwrapped";
@@ -37,7 +37,7 @@ buildDotnetModule {
     owner = "EverestAPI";
     repo = "Olympus";
     fetchSubmodules = true; # Required. See upstream's README.
-    hash = "sha256-+8Hd7oPPWQVdTNR8K6SU2BfqRYl8w1kCE6Fww30cf7A=";
+    hash = "sha256-SmF/Q6xJFS52hdi4sqNyrT7KFDWsAakrMeijfF102kk=";
   };
 
   nativeBuildInputs = [
