From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.glances-api: 0.10.0 -> 0.11.0
Date: Mon, 26 Oct 2026 01:08:29 +0000
Message-ID: <579037.patch.5790ed1013d0@nixpkgs.nixlore.dev>
In-Reply-To: <579037@nixpkgs.nixlore.dev>
References: <579037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579037/commits/5790ed1013d076fdd8dbab8a2b0ae9853a523068
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-ecosystem/python-glances-api/compare/0.10.0...0.11.0

Changelog: https://github.com/home-assistant-ecosystem/python-glances-api/releases/tag/0.11.0
---
 pkgs/development/python-modules/glances-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glances-api/default.nix b/pkgs/development/python-modules/glances-api/default.nix
index a07b1f609509..8f59ddae4745 100644
--- a/pkgs/development/python-modules/glances-api/default.nix
+++ b/pkgs/development/python-modules/glances-api/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "glances-api";
-  version = "0.10.0";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-ecosystem";
     repo = "python-glances-api";
     tag = finalAttrs.version;
-    hash = "sha256-xYKjKbISNa1gIZMgmP+2HJFNoelZEzdP0oBoIzdI/Ro=";
+    hash = "sha256-iGZED6TOkFm1d/Au+iVajIB8Zxauxw3koGKuQMbMZno=";
   };
 
   build-system = [ poetry-core ];
