From: "Ofir" <admin@hostme.co.il>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Sun, 07 Sep 2025 20:10:38 +0000
Message-ID: <441028.patch.ebb6e2d89af6@nixpkgs.nixlore.dev>
In-Reply-To: <441028@nixpkgs.nixlore.dev>
References: <441028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441028/commits/ebb6e2d89af6da23ddf140f9a8542dc9c8509ab4
X-GitHub-Login: InSelfControll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warp-terminal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index f8a2df07dd17..5ab54f16297d 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -123,6 +123,7 @@ let
       imadnyc
       FlameFlag
       johnrtitor
+      InSelfControll
     ];
     platforms = platforms.darwin ++ [
       "x86_64-linux"
