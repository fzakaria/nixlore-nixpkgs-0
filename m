From: "cedric-star" <cdrc.wnsch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ap-visual-sorting: fix hash with fmt
Date: Tue, 19 May 2026 15:05:36 +0000
Message-ID: <521973.patch.94eb253a2c57@nixpkgs.nixlore.dev>
In-Reply-To: <521973@nixpkgs.nixlore.dev>
References: <521973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521973/commits/94eb253a2c575856cc9f74f3313416df6fe09418
X-GitHub-Login: cedric-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/ap-visual-sorting/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/ap-visual-sorting/package.nix b/pkgs/by-name/ap/ap-visual-sorting/package.nix
index c1ec83eeec7b..fa54a609669f 100644
--- a/pkgs/by-name/ap/ap-visual-sorting/package.nix
+++ b/pkgs/by-name/ap/ap-visual-sorting/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "cedric-star";
     repo = "ap-visual-sorting";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SPUfhQD4i04W3Om/qhcDGSs0/0qzv5EyijU43EovyZo="; 
+    hash = "sha256-SPUfhQD4i04W3Om/qhcDGSs0/0qzv5EyijU43EovyZo=";
   };
 
   __structuredAttrs = true; # NPV-166
