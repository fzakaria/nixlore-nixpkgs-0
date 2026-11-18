From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitogen: 0.3.54 -> 0.3.55
Date: Wed, 18 Nov 2026 09:34:52 +0000
Message-ID: <589847.patch.f38778b1edef@nixpkgs.nixlore.dev>
In-Reply-To: <589847@nixpkgs.nixlore.dev>
References: <589847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589847/commits/f38778b1edef731c4b88c89fddc62b209c7578fd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mitogen-hq/mitogen/compare/v0.3.54...v0.3.55

Changelog: https://github.com/mitogen-hq/mitogen/blob/v0.3.55/docs/changelog.rst
---
 pkgs/development/python-modules/mitogen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitogen/default.nix b/pkgs/development/python-modules/mitogen/default.nix
index aff6700b2f75..a156c6ef2b42 100644
--- a/pkgs/development/python-modules/mitogen/default.nix
+++ b/pkgs/development/python-modules/mitogen/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitogen";
-  version = "0.3.54";
+  version = "0.3.55";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitogen-hq";
     repo = "mitogen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fDi/XvRdVGb+cPkLyr78J5RUIcMS/2WO7fIROlHr7YI=";
+    hash = "sha256-3o8rsVKIMw2cwcQiHbPZMZ3xIyDpfokAIZQTQCDEDJc=";
   };
 
   build-system = [ setuptools ];
