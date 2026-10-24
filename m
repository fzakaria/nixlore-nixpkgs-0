From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mcp-server-fetch: 2026.8.31 -> 2.1.0
Date: Sat, 24 Oct 2026 21:04:54 +0000
Message-ID: <578499.patch.0e90f9d2cd81@nixpkgs.nixlore.dev>
In-Reply-To: <578499@nixpkgs.nixlore.dev>
References: <578499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578499/commits/0e90f9d2cd8174b4eb14e6a82cb2fdce0345db3a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release changelog: https://github.com/modelcontextprotocol/servers/releases/tag/v2.1.0
---
 pkgs/by-name/mc/mcp-server-fetch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
index 47cc324169d0..28cc969f79aa 100644
--- a/pkgs/by-name/mc/mcp-server-fetch/package.nix
+++ b/pkgs/by-name/mc/mcp-server-fetch/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mcp-server-fetch";
-  version = "2026.8.31";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "servers";
-    rev = "f4244583a6af9425633e433a3eec000d23f4e011";
-    hash = "sha256-bHknioQu8i5RcFlBBdXUQjsV4WN1IScnwohGRxXgGDk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gzT45m4S/S7sighNwYw4I01jiLsUrGh+9H9p0neaQDE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/fetch/";
