From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] newsflash: add changelog
Date: Sun, 16 Nov 2025 19:14:53 +0000
Message-ID: <462330.patch.e125e4c24a93@nixpkgs.nixlore.dev>
In-Reply-To: <462330@nixpkgs.nixlore.dev>
References: <462330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462330/commits/e125e4c24a9322d996e1da121d235a862a595526
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsflash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index e5fbc803a9d7..656265c6937c 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Modern feed reader designed for the GNOME desktop";
     homepage = "https://gitlab.com/news-flash/news_flash_gtk";
+    changelog = "https://gitlab.com/news-flash/news_flash_gtk/-/raw/${finalAttrs.src.tag}/data/io.gitlab.news_flash.NewsFlash.appdata.xml.in.in#:~:text=%3Crelease%20version=%22${finalAttrs.version}%22,%3C/release%3E";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       kira-bruneau
