From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whitesur-gtk-theme: 2026-07-07 -> 2026-08-08
Date: Wed, 12 Aug 2026 00:00:20 +0000
Message-ID: <551683.patch.b548aae4f5a5@nixpkgs.nixlore.dev>
In-Reply-To: <551683@nixpkgs.nixlore.dev>
References: <551683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551683/commits/b548aae4f5a530dce00af9b0ecdaece8b60b4fdb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whitesur-gtk-theme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
index 83e137312d7d..3c4fd03bb5ce 100644
--- a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
+++ b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
@@ -94,13 +94,13 @@ lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt"
   stdenv.mkDerivation
   rec {
     pname = "whitesur-gtk-theme";
-    version = "2026-07-07";
+    version = "2026-08-08";
 
     src = fetchFromGitHub {
       owner = "vinceliuice";
       repo = "whitesur-gtk-theme";
       rev = version;
-      hash = "sha256-Um+OAg8fz5d/IXNHF6R6ECDealZKzgyBRODuyinujNc=";
+      hash = "sha256-L8hDF1P+4q7RqohIzYyAw3c6iQvecfQm6ga+IKG0IZ8=";
     };
 
     nativeBuildInputs = [
