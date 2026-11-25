From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-11-23 -> 2026-11-25
Date: Wed, 25 Nov 2026 11:36:31 +0000
Message-ID: <593006.patch.8f39307985e4@nixpkgs.nixlore.dev>
In-Reply-To: <593006@nixpkgs.nixlore.dev>
References: <593006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593006/commits/8f39307985e43f832799dc80b505fc1826cead88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-11-23...2026-11-25
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index b985bb2b9275..92cd4392b75a 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-11-23";
+  version = "2026-11-25";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-Z98IJkopXvjMnMruYKAp/YyIU4XZs0C0cAJO+f9knes=";
+    hash = "sha256-1kEnyyhXOIbGpIDJ2s9Jrelugldc4JJGFs22n8J4BrM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
