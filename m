From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dyalog: update download URL
Date: Mon, 16 Nov 2026 06:28:01 +0000
Message-ID: <588912.patch.556fa1495279@nixpkgs.nixlore.dev>
In-Reply-To: <588912@nixpkgs.nixlore.dev>
References: <588912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588912/commits/556fa1495279ae7e2487bdf5ec4a8fc89aba0407
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #588857

Assisted-by: Claude Code (Opus 5.5)
---
 pkgs/by-name/dy/dyalog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
index 8ac5bc7f42b3..fcd8ac944c60 100644
--- a/pkgs/by-name/dy/dyalog/package.nix
+++ b/pkgs/by-name/dy/dyalog/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
           hash,
         }:
         fetchurl {
-          url = "https://download.dyalog.com/download.php?file=${finalAttrs.shortVersion}/${prefix}_${finalAttrs.version}_${suffix}";
+          url = "https://dyalog.com/uploads/php/download.dyalog.com/download.php?file=${finalAttrs.shortVersion}/${prefix}_${finalAttrs.version}_${suffix}";
           inherit hash;
         };
     in
