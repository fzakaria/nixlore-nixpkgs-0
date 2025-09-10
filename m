From: "Mel Bourgeois" <mason.bourgeois@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dysk: mark supported on platforms.darwin
Date: Wed, 10 Sep 2025 00:08:11 +0000
Message-ID: <441618.patch.4178c8660776@nixpkgs.nixlore.dev>
In-Reply-To: <441618@nixpkgs.nixlore.dev>
References: <441618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441618/commits/4178c866077657a19552a30b219f3638c8568e49
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dysk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
index 0ed880346f7a..b81d6b5e7908 100644
--- a/pkgs/by-name/dy/dysk/package.nix
+++ b/pkgs/by-name/dy/dysk/package.nix
@@ -37,6 +37,6 @@ rustPlatform.buildRustPackage rec {
       koral
     ];
     mainProgram = "dysk";
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
