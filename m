From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-publish: fix python error
Date: Tue, 22 Jul 2025 18:25:55 +0000
Message-ID: <427531.patch.cdec81212d0d@nixpkgs.nixlore.dev>
In-Reply-To: <427531@nixpkgs.nixlore.dev>
References: <427531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427531/commits/cdec81212d0d27f4e05422c4bc3ea67f8c7fb1f1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-publish/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-publish/package.nix b/pkgs/by-name/gi/git-publish/package.nix
index cc8908ebbbc5..c832ce3fb4b3 100644
--- a/pkgs/by-name/gi/git-publish/package.nix
+++ b/pkgs/by-name/gi/git-publish/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  python,
+  python3,
   perl,
   fetchFromGitHub,
   installShellFiles,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     perl
     installShellFiles
   ];
-  buildInputs = [ python ];
+  buildInputs = [ python3 ];
 
   installPhase = ''
     runHook preInstall
