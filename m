From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semgrep: 1.164.0 -> 1.170.0
Date: Sat, 06 Jun 2026 05:12:34 +0000
Message-ID: <528661.patch.1ba5cf178b7d@nixpkgs.nixlore.dev>
In-Reply-To: <528661@nixpkgs.nixlore.dev>
References: <528661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528661/commits/1ba5cf178b7dbdc6ad99625bbcc86be2770385eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/semgrep/common.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/semgrep/common.nix b/pkgs/development/python-modules/semgrep/common.nix
index e6343b7edba9..9435cf781292 100644
--- a/pkgs/development/python-modules/semgrep/common.nix
+++ b/pkgs/development/python-modules/semgrep/common.nix
@@ -1,9 +1,9 @@
 { lib }:
 
 rec {
-  version = "1.164.0";
+  version = "1.170.0";
 
-  srcHash = "sha256-ced287/jH+as/1rGBOfoZ06UuQ1sf1YI4AMHbHrtnHU=";
+  srcHash = "sha256-RSehhm/NHJAu2N+mvfRRcm+fCCXrrGE9uFjD61EioUA=";
 
   # This tag is used to select the correct wheel from PyPI.
   # It is updated by the update.sh script.
@@ -17,8 +17,8 @@ rec {
     "cli/src/semgrep/semgrep_interfaces" = {
       owner = "semgrep";
       repo = "semgrep-interfaces";
-      rev = "f4a74a03e8ec3dd368b96101648a3210e03fa61e";
-      hash = "sha256-dy+oOB0QmZjMpTYINSPIjzhpN6d/45DaajqumKIYxC4=";
+      rev = "9ad32cd0e17f8aa437ad12adf445c4f0244c267e";
+      hash = "sha256-9MtlXLETTrsS5LqSbVsandCdA4EzqDN6WBTtUvOrvuw=";
     };
   };
 
@@ -29,15 +29,15 @@ rec {
   core = {
     x86_64-linux = {
       platform = "manylinux_2_34_x86_64";
-      hash = "sha256-dFrlzhvvfJsDyStDHRdMpu54AaXioEfGSsIQTH5pUvs=";
+      hash = "sha256-Cafo7v9eJUkWESSVcYTzVm9IQ3CqYSfkJYl873JeuZs=";
     };
     aarch64-linux = {
       platform = "manylinux_2_34_aarch64";
-      hash = "sha256-N24E9xOyRO7pXopRs+gSQM2nwHE214GfcntcoH7H7Kk=";
+      hash = "sha256-quoIDSTXilz8RrAqQJngUnUmT6sH0IB1OPN9VirzRIE=";
     };
     aarch64-darwin = {
       platform = "macosx_11_0_arm64";
-      hash = "sha256-AsKxA5Wmy3NEQJ0kS6ylE33d0W86e9F494aiIkwyrcA=";
+      hash = "sha256-3nyG2RY77dSCxUlgkvHyvK7kX1c64nA2IEOP/f8vAW8=";
     };
   };
 
