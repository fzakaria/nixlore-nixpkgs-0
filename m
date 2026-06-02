From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yalexs: 9.2.2 -> 9.2.7
Date: Tue, 02 Jun 2026 18:03:10 +0000
Message-ID: <527235.patch.b00cd2ee9725@nixpkgs.nixlore.dev>
In-Reply-To: <527235@nixpkgs.nixlore.dev>
References: <527235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527235/commits/b00cd2ee9725534c7fe1c6ab7a7f9a460f8f00c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/yalexs/compare/v9.2.2...v9.2.7

Changelog: https://github.com/bdraco/yalexs/blob/v9.2.7/CHANGELOG.md
---
 pkgs/development/python-modules/yalexs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yalexs/default.nix b/pkgs/development/python-modules/yalexs/default.nix
index 525fae0932e7..4945caa07cf7 100644
--- a/pkgs/development/python-modules/yalexs/default.nix
+++ b/pkgs/development/python-modules/yalexs/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "yalexs";
-  version = "9.2.2";
+  version = "9.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
     repo = "yalexs";
     tag = "v${version}";
-    hash = "sha256-YI/wGI5EVnLXBFEDHGzgRJQYb79uc5wgMdkbNRYgi2E=";
+    hash = "sha256-HZN3ot5z/JbWZaWLffyTWLneD1gG3tTdYLKevXYnJnw=";
   };
 
   build-system = [ poetry-core ];
