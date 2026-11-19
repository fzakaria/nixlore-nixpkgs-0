From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cadical: drop old version hash and update metadata
Date: Thu, 19 Nov 2026 15:31:22 +0000
Message-ID: <590499.patch.5a958a002e5e@nixpkgs.nixlore.dev>
In-Reply-To: <590499@nixpkgs.nixlore.dev>
References: <590499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590499/commits/5a958a002e5ea1a5519bd91aa6e231833fa309ca
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- the old webpage is very outdated, so use GitHub as the webpage instead
- drop an old version hash not used by any other packages
---
 pkgs/by-name/ca/cadical/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cadical/package.nix b/pkgs/by-name/ca/cadical/package.nix
index 0b09ddf4a261..f278b6bade2e 100644
--- a/pkgs/by-name/ca/cadical/package.nix
+++ b/pkgs/by-name/ca/cadical/package.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
         "3.0.0" = "sha256-pymbSC6bwQQ0YCtJd3xWZiC22UEkFiKSLObSOnoQj9I=";
         "2.2.1" = "sha256-dYRaw9DI63Nqz0IJkfQYU4y00KSfq1Xv0xZuL1G15CY=";
         "2.1.3" = "sha256-W3kO+6nVzkmJXyHJU+NZWP0oatK3gon4EWF1/03rgL4=";
-        "2.0.0" = "sha256-qoeEM9SdpuFuBPeQlCzuhPLcJ+bMQkTUTGiT8QdU8rc=";
       }
       .${finalAttrs.version};
   };
@@ -119,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
-    homepage = "https://fmv.jku.at/cadical/";
+    homepage = "https://github.com/arminbiere/cadical";
     mainProgram = "cadical";
   };
 })
