From: =?utf-8?q?Th=C3=A9o_Bori?= <theobori@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mediawiki-langcodes: 0.2.24 -> 0.2.25
Date: Sat, 08 Aug 2026 11:42:18 +0000
Message-ID: <550460.patch.d38cbcf3caa7@nixpkgs.nixlore.dev>
In-Reply-To: <550460@nixpkgs.nixlore.dev>
References: <550460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550460/commits/d38cbcf3caa7e948d64beaa00fdb9fa51e8ee464
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mediawiki-langcodes/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mediawiki-langcodes/default.nix b/pkgs/development/python-modules/mediawiki-langcodes/default.nix
index 0468ad8c95c0..049b03f70b01 100644
--- a/pkgs/development/python-modules/mediawiki-langcodes/default.nix
+++ b/pkgs/development/python-modules/mediawiki-langcodes/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mediawiki-langcodes";
-  version = "0.2.24";
+  version = "0.2.25";
   pyproject = true;
 
   # Using fetchPypi instead of fetching from source for technical reason.
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "mediawiki_langcodes";
     inherit (finalAttrs) version;
-    hash = "sha256-uAfW6KAX1vaEUeEE7+xEE/AyeJ1xkockIF4wW+gvgRk=";
+    hash = "sha256-sZu96vMqDW5egNByDEJ+xRlOO61PVyQ2XyiHs27tGSg=";
   };
 
   build-system = [ setuptools ];
