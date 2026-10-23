From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stylelint: 17.14.1 -> 18.0.0-next.0
Date: Fri, 23 Oct 2026 13:34:44 +0000
Message-ID: <577867.patch.5bac0ad79542@nixpkgs.nixlore.dev>
In-Reply-To: <577867@nixpkgs.nixlore.dev>
References: <577867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577867/commits/5bac0ad79542b4c50e18ec531c7f6eb68d74c328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stylelint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stylelint/package.nix b/pkgs/by-name/st/stylelint/package.nix
index 4126d2760865..a923aac5e8e2 100644
--- a/pkgs/by-name/st/stylelint/package.nix
+++ b/pkgs/by-name/st/stylelint/package.nix
@@ -6,16 +6,16 @@
 }:
 buildNpmPackage rec {
   pname = "stylelint";
-  version = "17.14.1";
+  version = "18.0.0-next.0";
 
   src = fetchFromGitHub {
     owner = "stylelint";
     repo = "stylelint";
     tag = version;
-    hash = "sha256-r0a+Ls8Q0t7diKeUh3DNgXn5EaXGStyd4BMXIyu0Pv4=";
+    hash = "sha256-NjqgNiFDDjwdElobMXbAnUqcpaFLcBoi3rzjoZu51Wg=";
   };
 
-  npmDepsHash = "sha256-Smf0Je1eruumDrKGMRBY515H6xsRFuFuRXMXgCQ4f+k=";
+  npmDepsHash = "sha256-sPrlxzwxyXLPDcfTxoSOZRO145MapL7KdcRK6afq16Q=";
 
   dontNpmBuild = true;
 
