From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] git-latexdiff: use tag argument in src
Date: Thu, 20 Nov 2025 06:44:25 +0000
Message-ID: <463389.patch.619efc7f0de1@nixpkgs.nixlore.dev>
In-Reply-To: <463389@nixpkgs.nixlore.dev>
References: <463389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463389/commits/619efc7f0de136602b2c60f0ca93de5d6af2abbc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-latexdiff/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-latexdiff/package.nix b/pkgs/by-name/gi/git-latexdiff/package.nix
index 160fdfa5e474..f03dc904315b 100644
--- a/pkgs/by-name/gi/git-latexdiff/package.nix
+++ b/pkgs/by-name/gi/git-latexdiff/package.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchFromGitLab {
     hash = "sha256-DMoGEbCBuqUGjbna3yDpD4WNTikPudYRD4Wy1pPG2mw=";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     repo = "git-latexdiff";
     owner = "git-latexdiff";
   };
