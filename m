From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sequoia-sqop: use tag in src
Date: Thu, 22 Jan 2026 00:54:23 +0000
Message-ID: <482495.patch.53d963b59868@nixpkgs.nixlore.dev>
In-Reply-To: <482495@nixpkgs.nixlore.dev>
References: <482495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482495/commits/53d963b5986876dc560e566180404d7c123297bd
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sequoia-sqop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/sequoia-sqop/package.nix b/pkgs/by-name/se/sequoia-sqop/package.nix
index c8f7be74f609..176a5da4077c 100644
--- a/pkgs/by-name/se/sequoia-sqop/package.nix
+++ b/pkgs/by-name/se/sequoia-sqop/package.nix
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
     # From some reason the repository is not sequoia-sqop - like the command
     # generated etc
     repo = "sequoia-sop";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-7fyItwtzNia97fbLJ1YkpkS7KmCo3I81uksh3lNvxwU=";
   };
 
