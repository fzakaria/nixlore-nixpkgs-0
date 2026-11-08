From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orioledb: 1.10.1 -> 1.10.2
Date: Sun, 08 Nov 2026 12:34:14 +0000
Message-ID: <584933.patch.4649ad7aae72@nixpkgs.nixlore.dev>
In-Reply-To: <584933@nixpkgs.nixlore.dev>
References: <584933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584933/commits/4649ad7aae726129081c8500163b77c58cce1770
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/orioledb/orioledb/releases/tag/v1.10.2
---
 pkgs/by-name/or/orioledb/extension.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orioledb/extension.nix b/pkgs/by-name/or/orioledb/extension.nix
index 48b01caa9e17..444899c163c5 100644
--- a/pkgs/by-name/or/orioledb/extension.nix
+++ b/pkgs/by-name/or/orioledb/extension.nix
@@ -10,13 +10,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "orioledb";
-  version = "1.10.1";
+  version = "1.10.2";
 
   src = fetchFromGitHub {
     owner = "orioledb";
     repo = "orioledb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EjP4ak8b6EQzpObAOTm8+zSyIihk+mjg8yZVDoEZTms=";
+    hash = "sha256-/0qX8vvLxdWpP7RFvThWRO4g+XEEtyaFJedAttFg06c=";
   };
 
   buildInputs = postgresql.buildInputs ++ [
