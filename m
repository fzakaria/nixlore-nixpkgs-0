From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mcp: enable __structuredAttrs
Date: Wed, 17 Jun 2026 13:42:45 +0000
Message-ID: <532679.patch.4146e15c16d9@nixpkgs.nixlore.dev>
In-Reply-To: <532679@nixpkgs.nixlore.dev>
References: <532679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532679/commits/4146e15c16d9dde85a52c4fd60d03d6f256b2063
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

u
---
 pkgs/development/python-modules/mcp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index f804c12f5349..6d6ae50b6d82 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage (finalAttrs: {
   pname = "mcp";
   version = "1.27.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
