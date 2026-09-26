From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/51] paperclip: pin verified declarative reconciliation fixes
Date: Sat, 26 Sep 2026 21:00:47 +0000
Message-ID: <567242.patch.087818ad6ad2@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/087818ad6ad2acf8e89269545dbef118868d92fa
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 2ffd2b2daa18..dd76f16ae861 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "797570dd5d81f7f29afd8d577d519b9e65ecbc06";
-    hash = "sha256-m1A8vwlumZp8UGN+wkF3Sg4gp24L+zPh7GlCsco1BYQ=";
+    rev = "bcdfdd2ffbd28564c0d8b4e67624933c214c4d8f";
+    hash = "sha256-FkLonp88+PjyDgwrzDrRMtGuJv+oghgv3fe9nCCh3sI=";
   };
   runtimePath = lib.makeBinPath [
     curl
