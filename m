From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] palemoon-gtk2-bin: init at 33.8.1.1
Date: Sun, 10 Aug 2025 10:23:44 +0000
Message-ID: <432483.patch.6cdd6c90ff2e@nixpkgs.nixlore.dev>
In-Reply-To: <432483@nixpkgs.nixlore.dev>
References: <432483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432483/commits/6cdd6c90ff2e038d263a1338265f9d948b353ca9
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make testing the variant override more convenient.

(cherry picked from commit 0258f52c9e23c15bd95a6c7fa32f6cf1babc9254)
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 434eb08f7c60..9eec8b088e82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13656,6 +13656,7 @@ with pkgs;
   };
 
   palemoon-bin = callPackage ../applications/networking/browsers/palemoon/bin.nix { };
+  palemoon-gtk2-bin = palemoon-bin.override { withGTK3 = false; };
 
   pantalaimon = callPackage ../applications/networking/instant-messengers/pantalaimon { };
 
