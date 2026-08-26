From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domine: set license to gpl2Only
Date: Wed, 26 Aug 2026 09:58:05 +0000
Message-ID: <556690.patch.7cbbec771f86@nixpkgs.nixlore.dev>
In-Reply-To: <556690@nixpkgs.nixlore.dev>
References: <556690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556690/commits/7cbbec771f862d059058844f679ff44ed640eb6f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/breitburg/domine/blob/main/LICENSE
---
 pkgs/by-name/do/domine/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/domine/package.nix b/pkgs/by-name/do/domine/package.nix
index f33637e36c52..046c8202afc0 100644
--- a/pkgs/by-name/do/domine/package.nix
+++ b/pkgs/by-name/do/domine/package.nix
@@ -20,5 +20,6 @@ buildDartApplication {
   meta = {
     homepage = "https://github.com/breitburg/domine";
     mainProgram = "domine";
+    license = lib.licenses.gpl2Only;
   };
 }
