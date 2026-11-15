From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioamazondevices: 17.2.7 -> 17.2.12
Date: Sun, 15 Nov 2026 14:51:41 +0000
Message-ID: <588620.patch.ea5744c4e45e@nixpkgs.nixlore.dev>
In-Reply-To: <588620@nixpkgs.nixlore.dev>
References: <588620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588620/commits/ea5744c4e45ee14f5d4f72caa0b5614ecef154ce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chemelli74/aioamazondevices/compare/v17.2.7...v17.2.12

Changelog: https://github.com/chemelli74/aioamazondevices/blob/v17.2.12/CHANGELOG.md
---
 pkgs/development/python-modules/aioamazondevices/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioamazondevices/default.nix b/pkgs/development/python-modules/aioamazondevices/default.nix
index fbd2ad9f2c44..6f00d62b194a 100644
--- a/pkgs/development/python-modules/aioamazondevices/default.nix
+++ b/pkgs/development/python-modules/aioamazondevices/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioamazondevices";
-  version = "17.2.7";
+  version = "17.2.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "chemelli74";
     repo = "aioamazondevices";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-romfGSbWiLgnQU7LMZ9WXYYXrr2kpvvIxCBBM2TjIIA=";
+    hash = "sha256-RSUg7izsLcnadT3zBjV+8s8sxytzT8eLV7Vi7gbypHc=";
   };
 
   postPatch = ''
