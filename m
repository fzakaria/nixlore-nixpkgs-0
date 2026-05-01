From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typer-injector: 0.2.0 -> 0.3.0
Date: Fri, 01 May 2026 15:42:05 +0000
Message-ID: <515509.patch.5fe25516d9b8@nixpkgs.nixlore.dev>
In-Reply-To: <515509@nixpkgs.nixlore.dev>
References: <515509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515509/commits/5fe25516d9b841f6bd6d494807de64c9b96d7ba4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BenjyWiener/typer-injector/compare/v0.2.0...v0.3.0
---
 .../python-modules/typer-injector/default.nix            | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/typer-injector/default.nix b/pkgs/development/python-modules/typer-injector/default.nix
index b65096ff5aa6..768fd480039b 100644
--- a/pkgs/development/python-modules/typer-injector/default.nix
+++ b/pkgs/development/python-modules/typer-injector/default.nix
@@ -10,21 +10,16 @@
 
 buildPythonPackage rec {
   pname = "typer-injector";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BenjyWiener";
     repo = "typer-injector";
     tag = "v${version}";
-    hash = "sha256-nwEYFw+4jeF/SoaZWR51VWRezqBFjGoLiVgJWdPNoIk=";
+    hash = "sha256-rhYeTNQh1DZuQ7/yNleZPMMBiF29OrcT0vr/yb5HJXk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "typer-slim" "typer"
-  '';
-
   build-system = [
     hatch-vcs
     hatchling
