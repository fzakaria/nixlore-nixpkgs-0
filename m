From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygeosphere-warnings: 0.1.2 -> 0.2.1
Date: Tue, 17 Nov 2026 22:54:18 +0000
Message-ID: <589673.patch.afec21f1a4a1@nixpkgs.nixlore.dev>
In-Reply-To: <589673@nixpkgs.nixlore.dev>
References: <589673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589673/commits/afec21f1a4a1a49e7d07ed86fd0944b5420e6c6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pygeosphere-warnings/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygeosphere-warnings/default.nix b/pkgs/development/python-modules/pygeosphere-warnings/default.nix
index 26a92718cf43..6965b8b8624c 100644
--- a/pkgs/development/python-modules/pygeosphere-warnings/default.nix
+++ b/pkgs/development/python-modules/pygeosphere-warnings/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pygeosphere-warnings";
-  version = "0.1.2";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tklecka";
     repo = "pygeosphere-warnings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AQ2TQk5N+S4bW0OmrZj0la2UMIdpmxBUCMhbIkszm3g=";
+    hash = "sha256-gn0OY2H0wUexP9m2RpeMK6LHsC88ceIyyY9YY+dj2A4=";
   };
 
   build-system = [ hatchling ];
