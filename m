From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.mcp: 1.25.0 -> 1.26.0
Date: Mon, 26 Jan 2026 10:40:53 +0000
Message-ID: <483941.patch.5c145f5ec410@nixpkgs.nixlore.dev>
In-Reply-To: <483941@nixpkgs.nixlore.dev>
References: <483941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483941/commits/5c145f5ec410a7f7f8f643165edd04f8aaa03550
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/modelcontextprotocol/python-sdk/compare/v1.25.0...v1.26.0

Changelog: https://github.com/modelcontextprotocol/python-sdk/releases/tag/v1.26.0
---
 pkgs/development/python-modules/mcp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 9df48a47c598..aac367856b61 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "mcp";
-  version = "1.25.0";
+  version = "1.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${version}";
-    hash = "sha256-fSQCvKaNMeCzguM2tcTJJlAeZQmzSJmbfEK35D8pQcs=";
+    hash = "sha256-TGkAyuBcIstL2BCZYBWoi7PhnhoBvap67sLWGe0QUoU=";
   };
 
   # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
