From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opentype-feature-freezer: 1.32.3 -> 1.32.4
Date: Tue, 24 Nov 2026 01:46:55 +0000
Message-ID: <592376.patch.2d2bed309b57@nixpkgs.nixlore.dev>
In-Reply-To: <592376@nixpkgs.nixlore.dev>
References: <592376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592376/commits/2d2bed309b57cfcbdc45d5553536c2b837b4658c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opentype-feature-freezer/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/opentype-feature-freezer/default.nix b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
index 57b0e34a41bd..64b3aeb19c92 100644
--- a/pkgs/development/python-modules/opentype-feature-freezer/default.nix
+++ b/pkgs/development/python-modules/opentype-feature-freezer/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "opentype-feature-freezer";
-  version = "1.32.3";
+  version = "1.32.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twardoch";
     repo = "fonttools-opentype-feature-freezer";
     tag = "v${version}";
-    hash = "sha256-uwU9lsTK6XlKwar46DLTzjwtD/zQDJnC+Kq/sVNCNE0=";
+    hash = "sha256-KfNHi4LPKSvRWivBcyP5JZWbn6bAB+ccmmvIf05bAUc=";
   };
 
   build-system = [
