From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/49] python3Packages.mcp_2: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:32:04 +0000
Message-ID: <575230.patch.4f2b086a8d43@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/4f2b086a8d43cbf7bb9cb47813503e1b122a7006
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/2.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcp/2.nix b/pkgs/development/python-modules/mcp/2.nix
index a043609de6cc..6a897ad706e3 100644
--- a/pkgs/development/python-modules/mcp/2.nix
+++ b/pkgs/development/python-modules/mcp/2.nix
@@ -52,7 +52,6 @@ buildPythonPackage (finalAttrs: {
   pname = "mcp";
   version = "2.2.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
