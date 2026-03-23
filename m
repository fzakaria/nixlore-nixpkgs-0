From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.imgw-pib: 2.0.2 -> 2.0.4
Date: Mon, 23 Mar 2026 22:48:34 +0000
Message-ID: <502846.patch.2a6951d824cd@nixpkgs.nixlore.dev>
In-Reply-To: <502846@nixpkgs.nixlore.dev>
References: <502846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502846/commits/2a6951d824cd575bae12bf897da80f438060f000
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/imgw-pib/compare/2.0.2...2.0.4

Changelog: https://github.com/bieniu/imgw-pib/releases/tag/2.0.4
---
 pkgs/development/python-modules/imgw-pib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imgw-pib/default.nix b/pkgs/development/python-modules/imgw-pib/default.nix
index bdd03727b824..aa095f964959 100644
--- a/pkgs/development/python-modules/imgw-pib/default.nix
+++ b/pkgs/development/python-modules/imgw-pib/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imgw-pib";
-  version = "2.0.2";
+  version = "2.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "imgw-pib";
     tag = finalAttrs.version;
-    hash = "sha256-CXBeKckm73nDuncLbJywgV7SUckISqmESNHPis0n700=";
+    hash = "sha256-87Q1aKUmDPpay4nIhFZ37fU8XgR4mekbpYZ3BPkcmUw=";
   };
 
   build-system = [ setuptools ];
