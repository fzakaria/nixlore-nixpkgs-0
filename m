From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-07-31 -> 3.52.1-unstable-2025-09-04
Date: Fri, 05 Sep 2025 12:16:50 +0000
Message-ID: <440409.patch.dcacd9bd9685@nixpkgs.nixlore.dev>
In-Reply-To: <440409@nixpkgs.nixlore.dev>
References: <440409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440409/commits/dcacd9bd9685afbe1ec2bb5b839d0cc3babe0080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index 942f23467886..6a59c67e3207 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,15 +8,15 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-07-31";
+  version = "3.52.1-unstable-2025-09-04";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "502db9c439b0d748ca38b86e02765290cae9873e";
+    rev = "035b8be6de2b2e98a2edfc4d19e084c468e9ff20";
     fetchSubmodules = true;
-    hash = "sha256-C4/cYGopg+d/gAT3k79Xu5tmkBiUO2Za0pE921wV+k4=";
+    hash = "sha256-cQCLQquLZIWi4h1/84fzPRs+/3dkF6mrfXHC+8Fe7+w=";
   };
 
   propagatedBuildInputs = with python3Packages; [
