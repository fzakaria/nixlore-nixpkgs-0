From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-07-09 -> 2026-08-11
Date: Tue, 11 Aug 2026 13:05:32 +0000
Message-ID: <551486.patch.5fdcfa352adb@nixpkgs.nixlore.dev>
In-Reply-To: <551486@nixpkgs.nixlore.dev>
References: <551486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551486/commits/5fdcfa352adb2c65f6c19278a07abce6a9721c6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 12e0385e2724..997cd0e2ef84 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-07-09";
+  version = "2026-08-11";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-V9hRNS5F6XovML9coPqSq1letp67THqqocqKYWJtFkQ=";
+    hash = "sha256-U0Bov4JT8QjBiTy8EPM7+h/I9JqJf0lHl/3fSClilZA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
