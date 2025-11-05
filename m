From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theme-obsidian2: 2.24 -> 2.25
Date: Wed, 05 Nov 2025 05:21:06 +0000
Message-ID: <458728.patch.c2e260382e6d@nixpkgs.nixlore.dev>
In-Reply-To: <458728@nixpkgs.nixlore.dev>
References: <458728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458728/commits/c2e260382e6d5189eaada21e9d2b74e5fdcb6371
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theme-obsidian2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theme-obsidian2/package.nix b/pkgs/by-name/th/theme-obsidian2/package.nix
index 25bd7ccbb554..7813f74ec001 100644
--- a/pkgs/by-name/th/theme-obsidian2/package.nix
+++ b/pkgs/by-name/th/theme-obsidian2/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "theme-obsidian2";
-  version = "2.24";
+  version = "2.25";
 
   src = fetchurl {
     url = "https://github.com/madmaxms/theme-obsidian-2/releases/download/v${version}/obsidian-2-theme.tar.xz";
-    sha256 = "sha256-P+62cdYiCk8419S+u1w6EmzJL0rgHAh7G5eTuBOrAGY=";
+    sha256 = "sha256-Hajz2bFcsi+9kSjxuZ6Jav8t7S6trDUF5yJivw+Vypw=";
   };
 
   sourceRoot = ".";
