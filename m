From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaco-modbus: 1.1.0 -> 2.0.0
Date: Wed, 04 Nov 2026 10:42:28 +0000
Message-ID: <583136.patch.e6ff031e79d7@nixpkgs.nixlore.dev>
In-Reply-To: <583136@nixpkgs.nixlore.dev>
References: <583136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583136/commits/e6ff031e79d76375221a6c020da8740f7f53ca6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaco-modbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaco-modbus/default.nix b/pkgs/development/python-modules/kaco-modbus/default.nix
index c2e72833beac..50b30f654ce7 100644
--- a/pkgs/development/python-modules/kaco-modbus/default.nix
+++ b/pkgs/development/python-modules/kaco-modbus/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kaco-modbus";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "g4bri3lDev";
     repo = "kaco-modbus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qI+cUKZTX8rf/KBPDM6X6HJWPnU0c3yGQh02akeTTtw=";
+    hash = "sha256-zGGz5bIDv4F5TkdczwgSv8Ah4nuZpZ5mXjXFTCEsLDA=";
   };
 
   build-system = [ hatchling ];
