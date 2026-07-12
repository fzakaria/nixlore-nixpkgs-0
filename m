From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.structlog: 25.5.0 -> 26.1.0
Date: Sun, 12 Jul 2026 17:06:20 +0000
Message-ID: <541112.patch.c9e406bc4309@nixpkgs.nixlore.dev>
In-Reply-To: <541112@nixpkgs.nixlore.dev>
References: <541112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541112/commits/c9e406bc4309ed6f1d84eb19e9af705b2788a092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hynek/structlog/compare/25.5.0...26.1.0

Changelog: https://github.com/hynek/structlog/blob/26.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/structlog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/structlog/default.nix b/pkgs/development/python-modules/structlog/default.nix
index 10c60fc80aff..48f5f93ea2cb 100644
--- a/pkgs/development/python-modules/structlog/default.nix
+++ b/pkgs/development/python-modules/structlog/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "structlog";
-  version = "25.5.0";
+  version = "26.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "structlog";
     tag = version;
-    hash = "sha256-dY18eZ7IEzP/eKR7d2CjpTRr2KfXy+YmeZMueHkLSQY=";
+    hash = "sha256-Q31eqeRYAbwn6Cj3hkXfy3udeBHHglEk5/qTjKbBbL8=";
   };
 
   build-system = [
