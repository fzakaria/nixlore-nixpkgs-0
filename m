From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vunnel: 0.65.1 -> 0.66.0
Date: Mon, 02 Nov 2026 22:56:34 +0000
Message-ID: <582446.patch.0f0cdb5dfd0b@nixpkgs.nixlore.dev>
In-Reply-To: <582446@nixpkgs.nixlore.dev>
References: <582446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582446/commits/0f0cdb5dfd0bf3fb3bbf5f940f3c347541cf9ab5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/vunnel/compare/v0.65.1...v0.66.0

Changelog: https://github.com/anchore/vunnel/releases/tag/v0.66.0
---
 pkgs/by-name/vu/vunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index 26b0ae396bdd..b8e5bab73624 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "vunnel";
-  version = "0.65.1";
+  version = "0.66.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GGX65gYfR50cC0pMnv3zTpwKGg63Hk6MSEeN8HaYsEA=";
+    hash = "sha256-jAWgh/M9ystJwkxjfpRiA4BzsaL/GiBOVO3K8j/DmF4=";
     leaveDotGit = true;
   };
 
