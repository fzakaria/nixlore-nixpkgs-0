From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-compress: 1.6.0 -> 1.6.1
Date: Mon, 01 Sep 2025 00:13:22 +0000
Message-ID: <439028.patch.cdcbf8f61db3@nixpkgs.nixlore.dev>
In-Reply-To: <439028@nixpkgs.nixlore.dev>
References: <439028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439028/commits/cdcbf8f61db3dc903287afb9f1ad9639eaec8ae8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/starlette-compress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-compress/default.nix b/pkgs/development/python-modules/starlette-compress/default.nix
index 29a855d6333a..35c5b0756b4d 100644
--- a/pkgs/development/python-modules/starlette-compress/default.nix
+++ b/pkgs/development/python-modules/starlette-compress/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "starlette-compress";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Zaczero";
     repo = "starlette-compress";
     tag = version;
-    hash = "sha256-VEVPbCGE4BQo/0t/P785TyMHZGSKCicV6H0LbBsv8uo=";
+    hash = "sha256-JRg0WeMVTYnSh2an+/duSXzAigbjbCZ9NUsSNpXlFg8=";
   };
 
   build-system = [ hatchling ];
