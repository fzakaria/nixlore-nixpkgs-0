From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certbot: 5.10.0 -> 5.11.0
Date: Wed, 09 Dec 2026 09:04:29 +0000
Message-ID: <599754.patch.e8ded8d18637@nixpkgs.nixlore.dev>
In-Reply-To: <599754@nixpkgs.nixlore.dev>
References: <599754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599754/commits/e8ded8d186378fafbe5d97e60b3a96f6be06ec11
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certbot/certbot/compare/v5.10.0...v5.11.0

Changelog: https://github.com/certbot/certbot/blob/v5.11.0/certbot/CHANGELOG.md
---
 pkgs/development/python-modules/certbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index ab0e48974883..25eda53cf8f6 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "certbot";
-  version = "5.10.0";
+  version = "5.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+XPoVRF/1RgeETGHNIzgrojMAl2JWrJQ4B+EZn3u/40=";
+    hash = "sha256-yOOCK5aj+YzWcuaOGvtYdSUOJNswz6/1VlblPlwB7Os=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/certbot";
