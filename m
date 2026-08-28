From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-08-19 -> 2026-08-26
Date: Fri, 28 Aug 2026 14:26:14 +0000
Message-ID: <557404.patch.d1b0deac0822@nixpkgs.nixlore.dev>
In-Reply-To: <557404@nixpkgs.nixlore.dev>
References: <557404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557404/commits/d1b0deac0822e29783455d41b697c1f373ff512f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-08-19...2026-08-26
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index ba92d7f70ca4..b91fe1f664f0 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-08-19";
+  version = "2026-08-26";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-++sdxROs9U8X70vNzD/j2BscxbznJP0IJxskCuyipOQ=";
+    hash = "sha256-6U07t+NjxSlcvwb6mK+ycf8c29VsQ80qlhDsgj3Io1o=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
