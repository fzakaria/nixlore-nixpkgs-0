From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] varia: add emoji-country-flag python dependency
Date: Thu, 04 Dec 2025 13:21:23 +0000
Message-ID: <467828.patch.d2c2f04c9c2d@nixpkgs.nixlore.dev>
In-Reply-To: <467828@nixpkgs.nixlore.dev>
References: <467828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467828/commits/d2c2f04c9c2d6f4005139ab2a4b02b3a37e86fdf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f026ad75791a09e4bb4abab089025808ddadbe2d)
---
 pkgs/by-name/va/varia/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/va/varia/package.nix b/pkgs/by-name/va/varia/package.nix
index f7fd91d59a20..9362f5c4c32a 100644
--- a/pkgs/by-name/va/varia/package.nix
+++ b/pkgs/by-name/va/varia/package.nix
@@ -42,6 +42,7 @@ python3Packages.buildPythonApplication rec {
     pygobject3
     aria2p
     yt-dlp
+    emoji-country-flag
   ];
 
   postInstall = ''
