From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] invidious: remove pbsds from maintainers
Date: Thu, 17 Jul 2025 21:15:49 +0000
Message-ID: <426210.patch.f68224a5d438@nixpkgs.nixlore.dev>
In-Reply-To: <426210@nixpkgs.nixlore.dev>
References: <426210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426210/commits/f68224a5d4386c516cfdd540f9a07951958729de
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally added as a maintainer to get updates merged quickly. I don't use this anymore however and I am not even updated on how to set it up properly with the circumventions needed now for youtube not to block it.
---
 pkgs/by-name/in/invidious/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 6157e59d01da..d9befb33be44 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -137,7 +137,6 @@ crystal.buildCrystalPackage rec {
       _999eagle
       GaetanLepage
       sbruder
-      pbsds
     ];
   };
 }
