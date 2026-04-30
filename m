From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mmcif-pdbx: 2.0.1 -> 2.1.0
Date: Thu, 30 Apr 2026 05:47:08 +0000
Message-ID: <514953.patch.21ee6f629460@nixpkgs.nixlore.dev>
In-Reply-To: <514953@nixpkgs.nixlore.dev>
References: <514953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514953/commits/21ee6f629460e4118155c6fed1d49fa26e11b55b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mmcif-pdbx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mmcif-pdbx/default.nix b/pkgs/development/python-modules/mmcif-pdbx/default.nix
index b2266bb76d66..db961d8f3ae9 100644
--- a/pkgs/development/python-modules/mmcif-pdbx/default.nix
+++ b/pkgs/development/python-modules/mmcif-pdbx/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "mmcif-pdbx";
-  version = "2.0.1";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Electrostatics";
     repo = "mmcif_pdbx";
     tag = "v${version}";
-    hash = "sha256-ymMQ/q4IMoq+B8RvIdL0aqolKxyE/4rnVfd4bUV5OUY=";
+    hash = "sha256-HzRJ8bzUHAmF7WA20DefvgSNDxMaqJCxfgqTHrS0BqU=";
   };
 
   nativeBuildInputs = [ setuptools ];
