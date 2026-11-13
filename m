From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.certbot: 5.9.0 -> 5.10.0
Date: Fri, 13 Nov 2026 22:58:48 +0000
Message-ID: <587880.patch.9896037963ff@nixpkgs.nixlore.dev>
In-Reply-To: <587880@nixpkgs.nixlore.dev>
References: <587880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587880/commits/9896037963ff78244c60c1c0a3a009fddb0da61f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/certbot/certbot/compare/v5.9.0...v5.10.0

Changelog: https://github.com/certbot/certbot/blob/v5.10.0/certbot/CHANGELOG.md
---
 pkgs/development/python-modules/certbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/certbot/default.nix b/pkgs/development/python-modules/certbot/default.nix
index fb2712c610bc..ab0e48974883 100644
--- a/pkgs/development/python-modules/certbot/default.nix
+++ b/pkgs/development/python-modules/certbot/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "certbot";
-  version = "5.9.0";
+  version = "5.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "certbot";
     repo = "certbot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Josk4he121DjSNGgP3aZwN9lHsX3H3YaKvghTycXvm0=";
+    hash = "sha256-+XPoVRF/1RgeETGHNIzgrojMAl2JWrJQ4B+EZn3u/40=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/certbot";
