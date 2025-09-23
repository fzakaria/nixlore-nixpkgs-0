From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/99] python3Packages.py-datastruct: 1.1.0 -> 2.0.0
Date: Tue, 23 Sep 2025 10:22:10 +0000
Message-ID: <445493.patch.2aeaabf59f01@nixpkgs.nixlore.dev>
In-Reply-To: <445493@nixpkgs.nixlore.dev>
References: <445493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445493/commits/2aeaabf59f01cc281bc788fe99806e23ea8f918a
X-GitHub-Login: edejong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-datastruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-datastruct/default.nix b/pkgs/development/python-modules/py-datastruct/default.nix
index e735eacb5a56..4658e6550b09 100644
--- a/pkgs/development/python-modules/py-datastruct/default.nix
+++ b/pkgs/development/python-modules/py-datastruct/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "py-datastruct";
-  version = "1.1.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kuba2k2";
     repo = "datastruct";
     tag = "v${version}";
-    hash = "sha256-KEIvibGnQnIDMpmodWN2Az/ypc37ZyGvgVPC7voFmlA=";
+    hash = "sha256-oGgvEYfDVxSTrq5ymWyZx6WiTKsofNzQqUr6YBtfV2I=";
   };
 
   build-system = [ poetry-core ];
