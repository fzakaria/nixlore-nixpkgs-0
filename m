From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] varia: add python3 dependency emoji-country-flag
Date: Wed, 03 Dec 2025 18:25:00 +0000
Message-ID: <467546.patch.6b09d208d022@nixpkgs.nixlore.dev>
In-Reply-To: <467546@nixpkgs.nixlore.dev>
References: <467546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467546/commits/6b09d208d0220c455c5770fd7711d56561d3ce73
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
