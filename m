From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] anubis: add defelo as maintainer
Date: Sat, 19 Jul 2025 13:19:21 +0000
Message-ID: <426666.patch.360d07db183a@nixpkgs.nixlore.dev>
In-Reply-To: <426666@nixpkgs.nixlore.dev>
References: <426666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426666/commits/360d07db183ac0d72e6ca5c3b5be40c9210e1bd2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 588af0fe4d01cc3fabd27e1df47e252e2fdf38db)
---
 pkgs/by-name/an/anubis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index c5976c41a4ab..50ca02b7ad17 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -83,6 +83,7 @@ buildGoModule (finalAttrs: {
       soopyc
       ryand56
       sigmasquadron
+      defelo
     ];
     mainProgram = "anubis";
   };
