From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pyoverkiz: 1.19.3 -> 1.19.4
Date: Fri, 09 Jan 2026 20:01:00 +0000
Message-ID: <478504.patch.268aaf34feef@nixpkgs.nixlore.dev>
In-Reply-To: <478504@nixpkgs.nixlore.dev>
References: <478504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478504/commits/268aaf34feef97e43b23f10ae3cc4694460db13a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iMicknl/python-overkiz-api/compare/v1.19.3...v1.19.4

Changelog: https://github.com/iMicknl/python-overkiz-api/releases/tag/v1.19.4
---
 pkgs/development/python-modules/pyoverkiz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index fff97993a3e4..8adee2944f84 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "pyoverkiz";
-  version = "1.19.3";
+  version = "1.19.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iMicknl";
     repo = "python-overkiz-api";
     tag = "v${version}";
-    hash = "sha256-h7PGtcpBcYGlqdi4grbz7KG65zZO3x8Hf/J7n271sDs=";
+    hash = "sha256-8MU+FH6fpQREpJ0x4OXh4BIlBtWEW+fL+oQCipTk4zg=";
   };
 
   build-system = [ hatchling ];
