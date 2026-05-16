From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wargus: mark Warcess.zip as broken
Date: Sat, 16 May 2026 18:11:49 +0000
Message-ID: <521042.patch.ebb780929ebf@nixpkgs.nixlore.dev>
In-Reply-To: <521042@nixpkgs.nixlore.dev>
References: <521042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521042/commits/ebb780929ebf1811b2726b881bff7752158597eb
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was removed from archive.org
---
 pkgs/by-name/wa/wargus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
index 3119d1b833d2..a04532e8a22b 100644
--- a/pkgs/by-name/wa/wargus/package.nix
+++ b/pkgs/by-name/wa/wargus/package.nix
@@ -27,6 +27,7 @@ let
   dataDownload = fetchurl {
     url = "https://archive.org/download/warcraft-ii-tides-of-darkness_202105/Warcess.zip";
     sha256 = "0yxgvf8xpv1w2bjmny4a38pa3xcdgqckk9abj21ilkc5zqzqmm9b";
+    meta.broken = true;
   };
 
   data =
