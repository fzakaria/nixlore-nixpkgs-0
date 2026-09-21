From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-metadata: 0.2.5 -> 0.3.1
Date: Mon, 21 Sep 2026 16:12:57 +0000
Message-ID: <565599.patch.97ebcb3285e8@nixpkgs.nixlore.dev>
In-Reply-To: <565599@nixpkgs.nixlore.dev>
References: <565599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565599/commits/97ebcb3285e81a2e0b34a6ff586c23e624b8a5a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon-metadata/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-metadata/default.nix b/pkgs/development/python-modules/colcon-metadata/default.nix
index 16d0d8ae905e..3a523a91324e 100644
--- a/pkgs/development/python-modules/colcon-metadata/default.nix
+++ b/pkgs/development/python-modules/colcon-metadata/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage rec {
   pname = "colcon-metadata";
-  version = "0.2.5";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-metadata";
     tag = version;
-    hash = "sha256-CCyhtTsSjaeY/OKO8F1zYpk8yA4HlUoXVTVkyYEpVU8=";
+    hash = "sha256-y379Bv7dWQKq7wYGd3sm+41iCOiS3qRHg0kYQRPenkU=";
   };
   build-system = [ setuptools ];
 
