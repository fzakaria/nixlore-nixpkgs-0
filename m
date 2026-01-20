From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimalloc: 3.1.6 -> 3.2.8
Date: Tue, 20 Jan 2026 05:03:15 +0000
Message-ID: <481850.patch.3ce72e5a0679@nixpkgs.nixlore.dev>
In-Reply-To: <481850@nixpkgs.nixlore.dev>
References: <481850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481850/commits/3ce72e5a0679e9e8ea1b57f7b6bb691f1f0b776f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimalloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 34cea94853a2..8651630262a2 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mimalloc";
-  version = "3.1.6";
+  version = "3.2.8";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "mimalloc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7zG0Sqloanz/b+fkJ4wzO86uBmtf9fdYNAT9ixLouyY=";
+    hash = "sha256-tkk1hawVGqJ0hpCd0ceCQhioPv3kHMcuo5OdJD1Nq+U=";
   };
 
   doCheck = !stdenv.hostPlatform.isStatic;
