From: "MythbladeStudios" <201421987+MythbladeStudios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tela-circle-icon-theme: 2025-02-10 -> 2026-07-07
Date: Fri, 02 Oct 2026 04:34:49 +0000
Message-ID: <569287.patch.7402f0cabc76@nixpkgs.nixlore.dev>
In-Reply-To: <569287@nixpkgs.nixlore.dev>
References: <569287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569287/commits/7402f0cabc76de785c77c66c8e909533f810b342
X-GitHub-Login: MythbladeStudios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tela-circle-icon-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tela-circle-icon-theme/package.nix b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
index 32e86eb997c9..6095924b6700 100644
--- a/pkgs/by-name/te/tela-circle-icon-theme/package.nix
+++ b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
@@ -36,13 +36,13 @@ lib.checkListOfEnum "tela-circle-icon-theme: color variants"
   stdenvNoCC.mkDerivation
   rec {
     pname = "tela-circle-icon-theme";
-    version = "2025-02-10";
+    version = "2026-07-07";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "tela-circle-icon-theme";
       tag = version;
-      hash = "sha256-5Kqf6QNM+/JGGp2H3Vcl69Vh1iZYPq3HJxhvSH6k+eQ=";
+      hash = "sha256-0P4KLwrBPsLMaSdaq06dUe8E1qFoGLlMbWxZ89GebKE=";
     };
 
     nativeBuildInputs = [
