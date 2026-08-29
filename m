From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-08-26 -> 2026-08-29
Date: Sat, 29 Aug 2026 10:45:00 +0000
Message-ID: <557663.patch.b28f6d8e2395@nixpkgs.nixlore.dev>
In-Reply-To: <557663@nixpkgs.nixlore.dev>
References: <557663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557663/commits/b28f6d8e239594c187e5b8b8eb8d8ff50b56dd96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/exploit-database/exploitdb/-/compare/2026-08-26...2026-08-29
---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index b91fe1f664f0..11637f51653d 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-08-26";
+  version = "2026-08-29";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-6U07t+NjxSlcvwb6mK+ycf8c29VsQ80qlhDsgj3Io1o=";
+    hash = "sha256-AgBlsk1dXydoK4rZ9pkW23Ov8yWeXHVpo3WehZrqwzo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
