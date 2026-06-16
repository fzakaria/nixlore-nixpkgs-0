From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.low-index: 1.2.1 -> 1.3
Date: Tue, 16 Jun 2026 16:04:29 +0000
Message-ID: <532367.patch.e367fdbde4f0@nixpkgs.nixlore.dev>
In-Reply-To: <532367@nixpkgs.nixlore.dev>
References: <532367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532367/commits/e367fdbde4f01d574ff1f46e07c7a7eea622a266
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5d6d986a6466f2f0485de3ca04da3d0c8c945ee6)
---
 pkgs/development/python-modules/low-index/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/low-index/default.nix b/pkgs/development/python-modules/low-index/default.nix
index 0f0a48415c0e..6bd1711c40ee 100644
--- a/pkgs/development/python-modules/low-index/default.nix
+++ b/pkgs/development/python-modules/low-index/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "low-index";
-  version = "1.2.1";
+  version = "1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "3-manifolds";
     repo = "low_index";
     tag = "v${version}_as_released";
-    hash = "sha256-T8hzC9ulikQ1pUdbXgjuKAX5oMJEycPvXWv74rCkQGY=";
+    hash = "sha256-m3p05bqu70pMOsb9drW1B6+N893eBSZBFTNNS23OY6w=";
   };
 
   build-system = [ setuptools ];
