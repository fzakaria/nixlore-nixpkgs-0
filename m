From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] lnd: set meta.mainProgram
Date: Thu, 05 Nov 2026 08:13:21 +0000
Message-ID: <583510.patch.5e3f9b12a5ca@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/5e3f9b12a5cadc01ea0b40d2f76999f21bba40e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index fb43fbd4514e..f93796c5cc5a 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -51,5 +51,6 @@ buildGoModule (finalAttrs: {
       cypherpunk2140
       prusnak
     ];
+    mainProgram = "lnd";
   };
 })
