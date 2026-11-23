From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlette-admin: 1.0.3 -> 1.0.4
Date: Mon, 23 Nov 2026 01:01:57 +0000
Message-ID: <591923.patch.0eed6e83d576@nixpkgs.nixlore.dev>
In-Reply-To: <591923@nixpkgs.nixlore.dev>
References: <591923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591923/commits/0eed6e83d576c49f813e6795d4b28ed2f32a004c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://jowilf.github.io/starlette-admin/changelog/
---
 pkgs/development/python-modules/starlette-admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index 3e952c4f86e1..0ad5db5c3d8a 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "starlette-admin";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "starlette-admin";
     tag = version;
-    hash = "sha256-eWcACxkTkYJtKuU0oXvIvnsH1DbmlWyvGjgQv/G15uc=";
+    hash = "sha256-i5PT5bqm8W0L/88TnhW04nCrk7H/JoICt9HGvX6JN2c=";
   };
 
   build-system = [ hatchling ];
