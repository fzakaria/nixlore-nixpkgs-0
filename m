From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-10-22 -> 2026-10-23
Date: Fri, 23 Oct 2026 20:59:57 +0000
Message-ID: <578051.patch.146447d66e6f@nixpkgs.nixlore.dev>
In-Reply-To: <578051@nixpkgs.nixlore.dev>
References: <578051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578051/commits/146447d66e6fc9904c7e2df3acd182d24498579b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-10-22...2026-10-23
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 0d1d02f94035..8a2d60021578 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-10-22";
+  version = "2026-10-23";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-06YfOzJmGu66PNku1Mn9EcEqP5sJLnzL0a047vk6ijc=";
+    hash = "sha256-JsL10kg1n+yCWMyi4L+aChTk663xBOhrVzP1VZAmx/c=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
