From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.starlette-admin: 1.0.2 -> 1.0.3
Date: Sat, 24 Oct 2026 15:00:45 +0000
Message-ID: <578347.patch.62505b97de00@nixpkgs.nixlore.dev>
In-Reply-To: <578347@nixpkgs.nixlore.dev>
References: <578347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578347/commits/62505b97de00daf8815d4b01b3b6130cc03555bb
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://jowilf.github.io/starlette-admin/changelog/
---
 pkgs/development/python-modules/starlette-admin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-admin/default.nix b/pkgs/development/python-modules/starlette-admin/default.nix
index 5285ce91eb12..3e952c4f86e1 100644
--- a/pkgs/development/python-modules/starlette-admin/default.nix
+++ b/pkgs/development/python-modules/starlette-admin/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "starlette-admin";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jowilf";
     repo = "starlette-admin";
     tag = version;
-    hash = "sha256-7D7TQZl2edPb4W/Ix0K1qUF8GDTffiFbiPLNOAbpqI0=";
+    hash = "sha256-eWcACxkTkYJtKuU0oXvIvnsH1DbmlWyvGjgQv/G15uc=";
   };
 
   build-system = [ hatchling ];
