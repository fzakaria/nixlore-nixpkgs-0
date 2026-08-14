From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-08-11 -> 2026-08-12
Date: Fri, 14 Aug 2026 07:09:58 +0000
Message-ID: <552564.patch.5a0ab49a2062@nixpkgs.nixlore.dev>
In-Reply-To: <552564@nixpkgs.nixlore.dev>
References: <552564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552564/commits/5a0ab49a20622bb643be6356c16cec5df25f8b78
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-08-11...2026-08-12
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 997cd0e2ef84..b688d782fdad 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-08-11";
+  version = "2026-08-12";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-U0Bov4JT8QjBiTy8EPM7+h/I9JqJf0lHl/3fSClilZA=";
+    hash = "sha256-hVJa7bvd6fPVYNuYqVYIpfxcHyeDWQzMDJWH8blyrvw=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
