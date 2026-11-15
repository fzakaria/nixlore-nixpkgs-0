From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orioledb: 1.10.2 -> 1.10.3
Date: Sun, 15 Nov 2026 12:33:23 +0000
Message-ID: <588581.patch.85997df16709@nixpkgs.nixlore.dev>
In-Reply-To: <588581@nixpkgs.nixlore.dev>
References: <588581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588581/commits/85997df1670954bf9630d44c01e5c70d5e5b5040
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/orioledb/orioledb/releases/tag/v1.10.3
---
 pkgs/by-name/or/orioledb/extension.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/or/orioledb/extension.nix b/pkgs/by-name/or/orioledb/extension.nix
index 444899c163c5..f4adfca53af8 100644
--- a/pkgs/by-name/or/orioledb/extension.nix
+++ b/pkgs/by-name/or/orioledb/extension.nix
@@ -10,13 +10,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "orioledb";
-  version = "1.10.2";
+  version = "1.10.3";
 
   src = fetchFromGitHub {
     owner = "orioledb";
     repo = "orioledb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/0qX8vvLxdWpP7RFvThWRO4g+XEEtyaFJedAttFg06c=";
+    hash = "sha256-fqIOSJqq/u2XdXgELtB27F5v+T5dpzVR3LL+zM9EXiY=";
   };
 
   buildInputs = postgresql.buildInputs ++ [
