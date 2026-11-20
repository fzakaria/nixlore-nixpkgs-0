From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shelfmark: 1.6.1 -> 1.7.0
Date: Fri, 20 Nov 2026 23:26:02 +0000
Message-ID: <591068.patch.f967084b6b7c@nixpkgs.nixlore.dev>
In-Reply-To: <591068@nixpkgs.nixlore.dev>
References: <591068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591068/commits/f967084b6b7ce47d18ad25ff426b404d171ca28e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shelfmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shelfmark/package.nix b/pkgs/by-name/sh/shelfmark/package.nix
index 21fc06652ef1..a583b13ccdb4 100644
--- a/pkgs/by-name/sh/shelfmark/package.nix
+++ b/pkgs/by-name/sh/shelfmark/package.nix
@@ -41,13 +41,13 @@ let
     publicsuffixlist
   ];
 
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "calibrain";
     repo = "shelfmark";
     tag = "v${version}";
-    hash = "sha256-/AF+Uzu+P7yKFiC8lIN6EBbDVdbqs174HMkivb9/+gE=";
+    hash = "sha256-n0NB1pY8smabkWh+ecXXnBqkjRetfIA+8wYCUj3jo90=";
   };
 
   frontend = buildNpmPackage (finalAttrs: {
