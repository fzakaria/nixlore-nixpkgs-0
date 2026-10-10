From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loqedapi: 2.1.16 -> 2.1.17
Date: Sat, 10 Oct 2026 08:03:10 +0000
Message-ID: <572383.patch.943dbb5a9aa2@nixpkgs.nixlore.dev>
In-Reply-To: <572383@nixpkgs.nixlore.dev>
References: <572383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572383/commits/943dbb5a9aa2612864cd184b4e4d3fb4ad1d1a6f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cpolhout/loqedAPI/compare/v2.1.16...v2.1.17

Changelog: https://github.com/cpolhout/loqedAPI/releases/tag/v2.1.17
---
 pkgs/development/python-modules/loqedapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/loqedapi/default.nix b/pkgs/development/python-modules/loqedapi/default.nix
index 82e4f9d17f30..28c34f51e17a 100644
--- a/pkgs/development/python-modules/loqedapi/default.nix
+++ b/pkgs/development/python-modules/loqedapi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "loqedapi";
-  version = "2.1.16";
+  version = "2.1.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cpolhout";
     repo = "loqedAPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tWdoXdcizSpuhp+lpM1h8w4NCUbCsn4SO0lW4FV09UU=";
+    hash = "sha256-0gYPo6uYR6FZk2bV01PcoiWitGiWU0sGQTr+qjYO7U4=";
   };
 
   build-system = [
