From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-11-25 -> 2026-11-30
Date: Tue, 01 Dec 2026 08:02:33 +0000
Message-ID: <596002.patch.27f40e3546e7@nixpkgs.nixlore.dev>
In-Reply-To: <596002@nixpkgs.nixlore.dev>
References: <596002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596002/commits/27f40e3546e7486d95da39e28aba71b50c0cd102
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-11-25...2026-11-30
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 92cd4392b75a..12ca95202979 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-11-25";
+  version = "2026-11-30";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-1kEnyyhXOIbGpIDJ2s9Jrelugldc4JJGFs22n8J4BrM=";
+    hash = "sha256-QRovS48zNGrfxNJmXtwCUMg1ndTMtSHKF/b+lO6lCW8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
