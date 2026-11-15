From: "Ignat Loskutov" <ignat.loskutov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-syntax-highlighting: remove myself from maintainers
Date: Sun, 15 Nov 2026 12:27:24 +0000
Message-ID: <588577.patch.eb5eb0dfe37c@nixpkgs.nixlore.dev>
In-Reply-To: <588577@nixpkgs.nixlore.dev>
References: <588577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588577/commits/eb5eb0dfe37c4d7bcc042547780fc0b35b2ec8e4
X-GitHub-Login: loskutov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-syntax-highlighting/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix b/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix
index d9387d13831c..982fa86812c5 100644
--- a/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix
+++ b/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       gepbird
-      loskutov
     ];
   };
 })
