From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/49] python3Packages.mcp-types: remove redundant structuredAttrs
Date: Sat, 17 Oct 2026 12:31:31 +0000
Message-ID: <575230.patch.41b537ee3b11@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/41b537ee3b11f38ed10d1541633870855bf40a7a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp-types/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcp-types/default.nix b/pkgs/development/python-modules/mcp-types/default.nix
index 214ca8b36216..bcff58461344 100644
--- a/pkgs/development/python-modules/mcp-types/default.nix
+++ b/pkgs/development/python-modules/mcp-types/default.nix
@@ -16,7 +16,6 @@ buildPythonPackage (finalAttrs: {
   pname = "mcp-types";
   inherit (mcp_2) version src;
   pyproject = true;
-  __structuredAttrs = true;
 
   sourceRoot = "${finalAttrs.src.name}/src/mcp-types";
 
