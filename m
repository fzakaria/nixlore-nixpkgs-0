From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.murmurhash: 1.0.15 -> 1.0.16
Date: Mon, 16 Nov 2026 14:25:02 +0000
Message-ID: <589048.patch.489a9cea5c4f@nixpkgs.nixlore.dev>
In-Reply-To: <589048@nixpkgs.nixlore.dev>
References: <589048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589048/commits/489a9cea5c4f1773f4a0b6eaee9c44d463785731
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/murmurhash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/murmurhash/default.nix b/pkgs/development/python-modules/murmurhash/default.nix
index 2812709dfca3..d6f5350a9028 100644
--- a/pkgs/development/python-modules/murmurhash/default.nix
+++ b/pkgs/development/python-modules/murmurhash/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "murmurhash";
-  version = "1.0.15";
+  version = "1.0.16";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-WOKye3hH+eKm7fELR6jI3XCkcF9F3Mt792rq2s9WugE=";
+    hash = "sha256-CXlKzofYfUrb7+bGFKMezFzGXvgVpcYaAr8wVRUL278=";
   };
 
   postPatch = ''
