From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.typer: 0.22.0 -> 0.24.0
Date: Mon, 16 Feb 2026 14:40:13 +0000
Message-ID: <491060.patch.f8dd6bd3840f@nixpkgs.nixlore.dev>
In-Reply-To: <491060@nixpkgs.nixlore.dev>
References: <491060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491060/commits/f8dd6bd3840f3f2a37a29da90fca8186cc5bd474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastapi/typer/compare/0.22.0...0.24.0

Changelog: https://github.com/tiangolo/typer/releases/tag/0.24.0
---
 pkgs/development/python-modules/typer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 762e0eb447d8..c9bc634b3549 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "typer";
-  version = "0.22.0";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "typer";
     tag = version;
-    hash = "sha256-XwfvMtDyBKim3e3kmRZa3G6r1k9jmurwbuVmpyLG/Z0=";
+    hash = "sha256-ha/cT2+I9/WUjb7ZXSKqLSocZ3vq0N1fm4RvRpsXIDc=";
   };
 
   postPatch = ''
