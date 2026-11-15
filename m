From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wolf-comm: 0.0.52 -> 0.0.53
Date: Sun, 15 Nov 2026 15:10:04 +0000
Message-ID: <588629.patch.899b2920e84f@nixpkgs.nixlore.dev>
In-Reply-To: <588629@nixpkgs.nixlore.dev>
References: <588629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588629/commits/899b2920e84f87bac3ec5fe2438f5443fb231334
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wolf-comm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wolf-comm/default.nix b/pkgs/development/python-modules/wolf-comm/default.nix
index cea000564780..cfad72f11c55 100644
--- a/pkgs/development/python-modules/wolf-comm/default.nix
+++ b/pkgs/development/python-modules/wolf-comm/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "wolf-comm";
-  version = "0.0.52";
+  version = "0.0.53";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "janrothkegel";
     repo = "wolf-comm";
     tag = version;
-    hash = "sha256-IdV52+/2GTsAtlN3mvdtSf6B2WS6w3SvAOaZyZA/e+I=";
+    hash = "sha256-dyQepyWYN+1R+DjMrGW1mEEBMD9wfI8uGrRoXGeWcEk=";
   };
 
   build-system = [ setuptools ];
