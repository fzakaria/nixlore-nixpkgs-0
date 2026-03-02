From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rime-moegirl: fix license
Date: Mon, 02 Mar 2026 07:38:17 +0000
Message-ID: <495732.patch.e1cc0d981756@nixpkgs.nixlore.dev>
In-Reply-To: <495732@nixpkgs.nixlore.dev>
References: <495732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495732/commits/e1cc0d981756a80acdb89f390cd6f99a458b95df
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-moegirl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rime-moegirl/package.nix b/pkgs/by-name/ri/rime-moegirl/package.nix
index c0ba17f0c8ea..9dcb3d6679ed 100644
--- a/pkgs/by-name/ri/rime-moegirl/package.nix
+++ b/pkgs/by-name/ri/rime-moegirl/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "RIME dictionary file for entries from zh.moegirl.org.cn";
     homepage = "https://github.com/outloudvi/mw2fcitx/releases";
     license = with lib.licenses; [
-      unlicense # the tool packaging dictionary
+      mit # the tool packaging dictionary
       cc-by-nc-sa-30 # moegirl wiki itself
     ];
   };
