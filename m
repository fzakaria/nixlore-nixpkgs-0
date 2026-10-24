From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-10-23 -> 2026-10-24
Date: Sat, 24 Oct 2026 17:21:27 +0000
Message-ID: <578396.patch.056041c12dce@nixpkgs.nixlore.dev>
In-Reply-To: <578396@nixpkgs.nixlore.dev>
References: <578396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578396/commits/056041c12dce1c91ead8dfebff28fa542c991061
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-10-23...2026-10-24
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 8a2d60021578..d21ffc0a7659 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-10-23";
+  version = "2026-10-24";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-JsL10kg1n+yCWMyi4L+aChTk663xBOhrVzP1VZAmx/c=";
+    hash = "sha256-tN+WV5FbTOmbGC36muiIakRoTGqWA/DFMbNM8uHCGXA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
