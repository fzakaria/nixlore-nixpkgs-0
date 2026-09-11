From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio-headless: inherit license from drawio
Date: Fri, 11 Sep 2026 04:44:55 +0000
Message-ID: <562135.patch.32e76d815df6@nixpkgs.nixlore.dev>
In-Reply-To: <562135@nixpkgs.nixlore.dev>
References: <562135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562135/commits/32e76d815df6bd43a642efdc9fe1c65f4507a584
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio-headless/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/drawio-headless/package.nix b/pkgs/by-name/dr/drawio-headless/package.nix
index 44349752154c..9fdd07d37e94 100644
--- a/pkgs/by-name/dr/drawio-headless/package.nix
+++ b/pkgs/by-name/dr/drawio-headless/package.nix
@@ -41,6 +41,6 @@ writeTextFile {
       tfc
     ];
     mainProgram = "drawio";
-    license = lib.licenses.mit; # Wrapper itself is MIT
+    inherit (drawio.meta) license;
   };
 }
