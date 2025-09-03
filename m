From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reflex: 0.8.7 -> 0.8.9
Date: Wed, 03 Sep 2025 08:58:15 +0000
Message-ID: <439787.patch.abb1c34f9ffc@nixpkgs.nixlore.dev>
In-Reply-To: <439787@nixpkgs.nixlore.dev>
References: <439787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439787/commits/abb1c34f9ffc3ea945b6dc72c065f16a70e84985
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reflex-dev/reflex/releases/tag/v0.8.9
---
 pkgs/development/python-modules/reflex/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
index 644f0c59bbcd..67416a62c7c8 100644
--- a/pkgs/development/python-modules/reflex/default.nix
+++ b/pkgs/development/python-modules/reflex/default.nix
@@ -10,7 +10,6 @@
   granian,
   hatchling,
   httpx,
-  jinja2,
   numpy,
   packaging,
   pandas,
@@ -43,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "reflex";
-  version = "0.8.7";
+  version = "0.8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "reflex-dev";
     repo = "reflex";
     tag = "v${version}";
-    hash = "sha256-ieR+Wxj1bJp3dQpw6j2Wki1nm4MWtVZ+UOtDl+6ip7M=";
+    hash = "sha256-foyMNW1ffBowEyCSD4SKPLGxWifQGQqKDRfqVFFX8Yw=";
   };
 
   # 'rich' is also somehow checked when building the wheel,
@@ -73,7 +72,6 @@ buildPythonPackage rec {
     granian
     granian.optional-dependencies.reload
     httpx
-    jinja2
     packaging # used in utils/prerequisites.py
     platformdirs
     psutil
