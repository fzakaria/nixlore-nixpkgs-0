From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/51] paperclip: refresh native deployment source after test fixes
Date: Sat, 26 Sep 2026 21:00:42 +0000
Message-ID: <567242.patch.f1573f2c6ffe@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242/commits/f1573f2c6ffe740f862a72aecccbeb84fad45826
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperclip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paperclip/package.nix b/pkgs/by-name/pa/paperclip/package.nix
index 67892a7113c6..6f453ba16033 100644
--- a/pkgs/by-name/pa/paperclip/package.nix
+++ b/pkgs/by-name/pa/paperclip/package.nix
@@ -33,8 +33,8 @@ let
   src = fetchFromGitHub {
     owner = "caniko";
     repo = "paperclip";
-    rev = "96bf11d46055d7b9b0e1c0d624797b1056c3161c";
-    hash = "sha256-Nb8B7aGBkEOBzqiSkUO1ukLWVrpbW1h9STNGHj4nbko=";
+    rev = "797570dd5d81f7f29afd8d577d519b9e65ecbc06";
+    hash = "sha256-m1A8vwlumZp8UGN+wkF3Sg4gp24L+zPh7GlCsco1BYQ=";
   };
   runtimePath = lib.makeBinPath [
     curl
