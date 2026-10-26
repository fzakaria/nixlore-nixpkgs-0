From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vunnel: 0.64.0 -> 0.65.1
Date: Mon, 26 Oct 2026 08:59:20 +0000
Message-ID: <579145.patch.a3bf2e98e0d5@nixpkgs.nixlore.dev>
In-Reply-To: <579145@nixpkgs.nixlore.dev>
References: <579145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579145/commits/a3bf2e98e0d5797643b7c264e00eb679026839b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/vunnel/compare/v0.64.0...v0.65.1

Changelog: https://github.com/anchore/vunnel/releases/tag/v0.65.1
---
 pkgs/by-name/vu/vunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index 06bcca512525..26b0ae396bdd 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "vunnel";
-  version = "0.64.0";
+  version = "0.65.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D5AUtTXzizUIjR/nMjyb2VC26ZcsrUTwHJ5KE7SM5Cw=";
+    hash = "sha256-GGX65gYfR50cC0pMnv3zTpwKGg63Hk6MSEeN8HaYsEA=";
     leaveDotGit = true;
   };
 
