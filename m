From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydsdl: 1.22.2 -> 1.25.0
Date: Mon, 26 Jan 2026 02:56:33 +0000
Message-ID: <483854.patch.5c8a4f416e46@nixpkgs.nixlore.dev>
In-Reply-To: <483854@nixpkgs.nixlore.dev>
References: <483854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483854/commits/5c8a4f416e4681bb85785afc3cdbc76503719033
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydsdl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydsdl/default.nix b/pkgs/development/python-modules/pydsdl/default.nix
index 097f1bd10f9a..a099877074aa 100644
--- a/pkgs/development/python-modules/pydsdl/default.nix
+++ b/pkgs/development/python-modules/pydsdl/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pydsdl";
-  version = "1.22.2";
+  version = "1.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenCyphal";
     repo = "pydsdl";
     tag = version;
-    hash = "sha256-JQE7e735arclu7avLu0Nf/ecULd0wuPmxyO3DtDsxLs=";
+    hash = "sha256-GD842PaOvy6UIgDBujsUmybmBczW2VwUeWOaN7LmFUE=";
   };
 
   build-system = [ setuptools ];
