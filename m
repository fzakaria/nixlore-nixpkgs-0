From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/51] paperclip: pin startup step diagnosis candidate
Date: Sat, 26 Sep 2026 21:01:06 +0000
Message-ID: <567242.patch.ad7dd3543b45@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/ad7dd3543b45589f5b76b2c8aa25646a26e615a7
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 0dea2d1aff8e..8a3a29d6f10f 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "1832a4326465dd2f0dbfbf43cd3bad6bf8375dd9";
-    hash = "sha256-qXtxp7JVyV/N8Lg6KXDFiPOnSbGeuYEIBmdNFuADhMs=";
+    rev = "0e777f5996107fe2f2d4a05d8d9d646fb9a46076";
+    hash = "sha256-iB2OBfpoBKtbhRt+jRY2ftOgWNsEj1/dXKcYjY8ku/c=";
   };
   runtimePath = lib.makeBinPath [
     coreutils
