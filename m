From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] altair: 8.5.9 -> 8.5.11
Date: Sat, 10 Oct 2026 01:45:15 +0000
Message-ID: <572313.patch.dc7d72fe341a@nixpkgs.nixlore.dev>
In-Reply-To: <572313@nixpkgs.nixlore.dev>
References: <572313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572313/commits/dc7d72fe341ab7ae9cd9768eae06a4c955b41158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altair/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/altair/package.nix b/pkgs/by-name/al/altair/package.nix
index e7100f1fd4a4..3f19fc4f7e37 100644
--- a/pkgs/by-name/al/altair/package.nix
+++ b/pkgs/by-name/al/altair/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "altair";
-  version = "8.5.9";
+  version = "8.5.11";
 
   src = fetchurl {
     url = "https://github.com/altair-graphql/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
-    sha256 = "sha256-8S2ADsnPofUVO8vUGh2pFS7f52FB3O1CyeGIVw0SE6o=";
+    sha256 = "sha256-WRAlsrDcw/xNwbFvEVvR/ErZa4aynfj8dBRMEVNrI78=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
