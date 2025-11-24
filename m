From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keepassxc: add ryand56 as maintainer
Date: Mon, 24 Nov 2025 17:48:16 +0000
Message-ID: <464638.patch.040378802245@nixpkgs.nixlore.dev>
In-Reply-To: <464638@nixpkgs.nixlore.dev>
References: <464638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464638/commits/04037880224554bd8d65adf2e2e2295af407fec3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b3203f7991f1bb4a8508efa134cfb5d69830974)
---
 pkgs/by-name/ke/keepassxc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index bd1ea5d9ea02..a15ee09cbf4f 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -189,6 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       blankparticle
       sigmasquadron
+      ryand56
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
