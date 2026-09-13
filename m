From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-09-04 -> 2026-09-12
Date: Sun, 13 Sep 2026 06:29:44 +0000
Message-ID: <562786.patch.79989253ceef@nixpkgs.nixlore.dev>
In-Reply-To: <562786@nixpkgs.nixlore.dev>
References: <562786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562786/commits/79989253ceeff7f24f94375b42d29035fb3c315c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-09-04...2026-09-12
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 2a0c2a6397bd..64651e1e2e46 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-09-04";
+  version = "2026-09-12";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-/drTJPDwlF6w57rV/w4GZme7U1k3f7l0drrdt31sgXM=";
+    hash = "sha256-DLXpEfd1B0pwCXWvTBwE122JEHnW2QW/st57YFE4vD4=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
