From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/51] paperclip: pin redaction-stable recovery candidate
Date: Sat, 26 Sep 2026 21:01:01 +0000
Message-ID: <567242.patch.bab278a311aa@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/bab278a311aa02d128d16e260e0af5f6e3290b66
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index c9aae3a39dba..63bba8b078b7 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "525bb695538cb5b5741ff9d3d01967faa69405f2";
-    hash = "sha256-qHtkmlcRczqJmHVBpSbgxgqcU3RI2nWHFNeL8Xnk/nE=";
+    rev = "3a349524fc089d15c2040269116c114fc40d1a5f";
+    hash = "sha256-KSfxnG1+MZLsUp8i1GZcn6Sj4HhETsHazPOKtc/3NfQ=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
