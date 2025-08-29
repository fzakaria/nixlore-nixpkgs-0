From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-q2: 1.7.6 -> 1.8.0
Date: Fri, 29 Aug 2025 22:44:27 +0000
Message-ID: <438412.patch.47b9e88a1145@nixpkgs.nixlore.dev>
In-Reply-To: <438412@nixpkgs.nixlore.dev>
References: <438412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438412/commits/47b9e88a114561a24b843368f80b8f1fbd64e076
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-q2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-q2/default.nix b/pkgs/development/python-modules/django-q2/default.nix
index 53f3d46dfd90..b878b464cc80 100644
--- a/pkgs/development/python-modules/django-q2/default.nix
+++ b/pkgs/development/python-modules/django-q2/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "django-q2";
-  version = "1.7.6";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-q2";
     repo = "django-q2";
     tag = "v${version}";
-    hash = "sha256-L2IrLKszo2UCpeioAwI8c636KwQgNCEJjHUDY2Ctv4A=";
+    hash = "sha256-SmTiplQzmMiK6xBs1TDikHE1ChI2twqemaP/ID6kvc4=";
   };
 
   postPatch = ''
