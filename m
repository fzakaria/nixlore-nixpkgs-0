From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.throttler: 1.2.2 -> 1.2.3
Date: Thu, 29 Jan 2026 23:51:01 +0000
Message-ID: <485175.patch.bc559e5d5bd8@nixpkgs.nixlore.dev>
In-Reply-To: <485175@nixpkgs.nixlore.dev>
References: <485175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485175/commits/bc559e5d5bd8e31560a1ccef9452bef2424324ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/throttler/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/throttler/default.nix b/pkgs/development/python-modules/throttler/default.nix
index 7c3281338126..4f5f501a2da2 100644
--- a/pkgs/development/python-modules/throttler/default.nix
+++ b/pkgs/development/python-modules/throttler/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "throttler";
-  version = "1.2.2";
+  version = "1.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uburuntu";
     repo = "throttler";
     tag = "v${version}";
-    hash = "sha256-fE35zPjBUn4e1VRkkIUMtYJ/+LbnUxnxyfnU+UEPwr4=";
+    hash = "sha256-zcKhHA1PDEpfp+I/zHaGeg1x1F2LM0m7GxMLGDscCsw=";
   };
 
   build-system = [ setuptools ];
