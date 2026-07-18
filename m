From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nampa: 1.0-unstable-2024-12-18 -> 1.0-unstable-2026-07-10
Date: Sat, 18 Jul 2026 06:28:30 +0000
Message-ID: <543137.patch.fee44eda6956@nixpkgs.nixlore.dev>
In-Reply-To: <543137@nixpkgs.nixlore.dev>
References: <543137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543137/commits/fee44eda6956582ba40c264f4913a301e08c66c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nampa/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nampa/default.nix b/pkgs/development/python-modules/nampa/default.nix
index 654b893ff01d..669b21b0aba8 100644
--- a/pkgs/development/python-modules/nampa/default.nix
+++ b/pkgs/development/python-modules/nampa/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage {
   pname = "nampa";
-  version = "1.0-unstable-2024-12-18";
+  version = "1.0-unstable-2026-07-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thebabush";
     repo = "nampa";
-    rev = "cb6a63aae64324f57bdc296064bc6aa2b99ff99a";
-    hash = "sha256-4NEfrx5cR6Zk713oBRZBe52mrbHKhs1doJFAdjnobig=";
+    rev = "4ab5b33e767caef3ae1d64eec3cb894ba2f287f8";
+    hash = "sha256-sCI4QaG/hHZKIw7kAK9/OLo5MFZyR0lA3t8xQiGFHOY=";
   };
 
   build-system = [ setuptools ];
