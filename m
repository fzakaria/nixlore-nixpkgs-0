From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-08-29 -> 2026-09-01
Date: Tue, 01 Sep 2026 21:21:27 +0000
Message-ID: <558917.patch.da943f89339a@nixpkgs.nixlore.dev>
In-Reply-To: <558917@nixpkgs.nixlore.dev>
References: <558917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558917/commits/da943f89339a03ef341166c9ee36925b03d7043a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-08-29...2026-09-01
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 11637f51653d..30cff7ef8595 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-08-29";
+  version = "2026-09-01";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-AgBlsk1dXydoK4rZ9pkW23Ov8yWeXHVpo3WehZrqwzo=";
+    hash = "sha256-ij3fq2Ji74OPKtFrZHLrPkAa4kAjqXprcxC9rxTEYbg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
