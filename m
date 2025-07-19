From: "silmaril42" <31900904+silmaril42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pkgs/by-name/ja/jalbum/package.nix
Date: Sat, 19 Jul 2025 18:15:57 +0000
Message-ID: <426724.patch.dc6ef7dc9740@nixpkgs.nixlore.dev>
In-Reply-To: <426724@nixpkgs.nixlore.dev>
References: <426724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426724/commits/dc6ef7dc9740979509ecda97fbde0de7f67b2262
X-GitHub-Login: silmaril42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: thtrf <82712122+thtrf@users.noreply.github.com>
---
 pkgs/by-name/ja/jalbum/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jalbum/package.nix b/pkgs/by-name/ja/jalbum/package.nix
index ff8df972774c..47c1b6805e5c 100644
--- a/pkgs/by-name/ja/jalbum/package.nix
+++ b/pkgs/by-name/ja/jalbum/package.nix
@@ -11,6 +11,7 @@
   curl,
   gnused,
 }:
+
 let
   openjdk = openjdk23.override { enableJavaFX = true; };
 in
