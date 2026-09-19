From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] bam: fix downloadPage url
Date: Sat, 19 Sep 2026 11:56:43 +0000
Message-ID: <564898.patch.6f87c8a56879@nixpkgs.nixlore.dev>
In-Reply-To: <564898@nixpkgs.nixlore.dev>
References: <564898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564898/commits/6f87c8a5687903f6e6557cd33da22688f6e4fb59
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitHub stopped redirecting GitHub Pages at github.com domain: https://github.blog/changelog/2021-01-29-github-pages-will-stop-redirecting-pages-sites-from-github-com-after-april-15-2021/
---
 pkgs/by-name/ba/bam/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bam/package.nix b/pkgs/by-name/ba/bam/package.nix
index 3d4dfa1cfb58..d704f8e5fa0d 100644
--- a/pkgs/by-name/ba/bam/package.nix
+++ b/pkgs/by-name/ba/bam/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.linux;
     license = lib.licenses.zlib;
-    downloadPage = "http://matricks.github.com/bam/";
+    downloadPage = "https://matricks.github.io/bam/";
   };
 })
