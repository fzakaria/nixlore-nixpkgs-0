From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.napari-plugin-engine: 0.2.0 -> 0.2.1
Date: Sun, 15 Feb 2026 07:44:51 +0000
Message-ID: <490596.patch.78db9321fc5d@nixpkgs.nixlore.dev>
In-Reply-To: <490596@nixpkgs.nixlore.dev>
References: <490596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490596/commits/78db9321fc5dddf1ba7aa13e95bc5e8b2c3992fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-plugin-engine/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/napari-plugin-engine/default.nix b/pkgs/development/python-modules/napari-plugin-engine/default.nix
index 96f3bb4f4aca..871bac9ed3ac 100644
--- a/pkgs/development/python-modules/napari-plugin-engine/default.nix
+++ b/pkgs/development/python-modules/napari-plugin-engine/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "napari-plugin-engine";
-  version = "0.2.0";
+  version = "0.2.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "napari-plugin-engine";
     tag = "v${version}";
-    hash = "sha256-cKpCAEYYRq3UPje7REjzhEe1J9mmrtXs8TBnxWukcNE=";
+    hash = "sha256-GdOip1ekw4MUzGugiaYQQvBKkZaKVoWI/rASelrNmAU=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
