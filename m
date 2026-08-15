From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] arc-theme: add myself as a maintainer
Date: Sat, 15 Aug 2026 19:32:10 +0000
Message-ID: <553074.patch.e39f220eff73@nixpkgs.nixlore.dev>
In-Reply-To: <553074@nixpkgs.nixlore.dev>
References: <553074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553074/commits/e39f220eff7322f388fee47bddaa6d31967e791e
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-theme/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index 0379d795d316..dbed2b3cfb4b 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -76,8 +76,9 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      simonvandel
+      kira-bruneau
       romildo
+      simonvandel
     ];
   };
 }
