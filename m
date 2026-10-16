From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ida-domain: 0.5.1-dev.2 -> 0.6.0
Date: Fri, 16 Oct 2026 19:44:23 +0000
Message-ID: <574955.patch.993a63702571@nixpkgs.nixlore.dev>
In-Reply-To: <574955@nixpkgs.nixlore.dev>
References: <574955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574955/commits/993a63702571222fd9db364726658e3e3c0fb04f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HexRaysSA/ida-domain/compare/v0.5.1-dev.2...v0.6.0

Changelog: https://github.com/HexRaysSA/ida-domain/releases/tag/v0.6.0
---
 pkgs/development/python-modules/ida-domain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ida-domain/default.nix b/pkgs/development/python-modules/ida-domain/default.nix
index db4fc17b8c2d..0fb2a476d416 100644
--- a/pkgs/development/python-modules/ida-domain/default.nix
+++ b/pkgs/development/python-modules/ida-domain/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-domain";
-  version = "0.5.1-dev.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HexRaysSA";
     repo = "ida-domain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3kZvyrke3YYrXg7h0njnLk+vTpqc896tGi+WisYJSrk=";
+    hash = "sha256-1HprtLuVMwlj7bIYgHD0kQHS/nd7l0fPDEzk0o22M7A=";
   };
 
   build-system = [ hatchling ];
