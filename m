From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gtfs-station-stop: 0.11.7 -> 0.11.8
Date: Thu, 17 Sep 2026 23:07:08 +0000
Message-ID: <564370.patch.af9af88f7243@nixpkgs.nixlore.dev>
In-Reply-To: <564370@nixpkgs.nixlore.dev>
References: <564370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564370/commits/af9af88f72434a69ed4d6ef6a86d19fcd194dde0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gtfs-station-stop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-station-stop/default.nix b/pkgs/development/python-modules/gtfs-station-stop/default.nix
index cd0f2c074a8c..efbc91fa07e6 100644
--- a/pkgs/development/python-modules/gtfs-station-stop/default.nix
+++ b/pkgs/development/python-modules/gtfs-station-stop/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gtfs-station-stop";
-  version = "0.11.7";
+  version = "0.11.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "gtfs-station-stop";
     tag = finalAttrs.version;
-    hash = "sha256-Z9pOdLXcNGK1ng7qhzg2J7CvSoDIOczN4P5Es5F2cLs=";
+    hash = "sha256-LAciJDrsFs3CbV7iSP+hG4ZZgkLOOJNSbZMJ3ejfzSs=";
   };
 
   build-system = [ hatchling ];
