From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ahocorapy: 1.6.2 -> 1.8.0
Date: Mon, 27 Jul 2026 18:56:59 +0000
Message-ID: <546387.patch.c756c5541809@nixpkgs.nixlore.dev>
In-Reply-To: <546387@nixpkgs.nixlore.dev>
References: <546387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546387/commits/c756c55418098771b544613c69b06b8bac787a8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ahocorapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ahocorapy/default.nix b/pkgs/development/python-modules/ahocorapy/default.nix
index 589e84089e9d..c8f1192cd685 100644
--- a/pkgs/development/python-modules/ahocorapy/default.nix
+++ b/pkgs/development/python-modules/ahocorapy/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "ahocorapy";
-  version = "1.6.2";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "abusix";
     repo = "ahocorapy";
     tag = version;
-    hash = "sha256-ynVkDnrZ12dpNPoKfUdw0/X06aORFkmXFMVH9u0Payo=";
+    hash = "sha256-mRSWkWCHjdSq9Rxj+GuflTBHEDRQCBMnKsb6LcbJudo=";
   };
 
   build-system = [ setuptools ];
