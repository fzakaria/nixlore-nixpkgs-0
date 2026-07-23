From: "joachimschmidt557" <joachim.schmidt557@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nimmm: remove unused pcre input
Date: Thu, 23 Jul 2026 18:21:04 +0000
Message-ID: <544952.patch.c0d6e2951aa5@nixpkgs.nixlore.dev>
In-Reply-To: <544952@nixpkgs.nixlore.dev>
References: <544952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544952/commits/c0d6e2951aa57144ecda75f632a25dce24ec06bc
X-GitHub-Login: joachimschmidt557
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimmm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nimmm/package.nix b/pkgs/by-name/ni/nimmm/package.nix
index f1e261d043c7..13ec62b3043f 100644
--- a/pkgs/by-name/ni/nimmm/package.nix
+++ b/pkgs/by-name/ni/nimmm/package.nix
@@ -3,7 +3,6 @@
   buildNimPackage,
   fetchFromGitHub,
   termbox,
-  pcre,
 }:
 
 buildNimPackage (finalAttrs: {
