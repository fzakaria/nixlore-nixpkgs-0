From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-07-28 -> 3.52.1-unstable-2025-07-31
Date: Thu, 07 Aug 2025 16:33:23 +0000
Message-ID: <431791.patch.8d02f252ff45@nixpkgs.nixlore.dev>
In-Reply-To: <431791@nixpkgs.nixlore.dev>
References: <431791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431791/commits/8d02f252ff45e3abd79329539221045f4eab3507
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index b3c532d4564a..942f23467886 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,15 +8,15 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-07-28";
+  version = "3.52.1-unstable-2025-07-31";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "a474b79f6456123e4ff30ce0c5f0d362c2c283ba";
+    rev = "502db9c439b0d748ca38b86e02765290cae9873e";
     fetchSubmodules = true;
-    hash = "sha256-wTd+P0xLTffKAwepUmT2nSQ9R34OkB7ENgbwpysAlRE=";
+    hash = "sha256-C4/cYGopg+d/gAT3k79Xu5tmkBiUO2Za0pE921wV+k4=";
   };
 
   propagatedBuildInputs = with python3Packages; [
