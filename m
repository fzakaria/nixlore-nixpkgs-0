From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reolink-aio: 0.21.18 -> 0.22.0
Date: Wed, 28 Oct 2026 06:20:49 +0000
Message-ID: <579941.patch.4f455e120495@nixpkgs.nixlore.dev>
In-Reply-To: <579941@nixpkgs.nixlore.dev>
References: <579941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579941/commits/4f455e1204952717fcbbd75f51a3f8f780ca9c4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 70c8a9a10d8e..0798a38ea9e2 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reolink-aio";
-  version = "0.21.18";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = finalAttrs.version;
-    hash = "sha256-LjwCCOARQldmTQ6zQzb4PJkNPFu2JdSVzx+HSkYrbDA=";
+    hash = "sha256-dg7HaPHm/gyP/dDpgF18jH3tKL6vFFUXKbB32QVgqjM=";
   };
 
   build-system = [ setuptools ];
