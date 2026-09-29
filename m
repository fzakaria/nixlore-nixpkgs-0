From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] fribidi: specify identifiers.cpeParts
Date: Tue, 29 Sep 2026 13:31:14 +0000
Message-ID: <568258.patch.20de8ed50891@nixpkgs.nixlore.dev>
In-Reply-To: <568258@nixpkgs.nixlore.dev>
References: <568258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568258/commits/20de8ed50891b4d464bc4bd9eabb4fa4a37a6b47
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48ba5d38f2ae5b71ad7f53f68d5ee8aec40ac857)
---
 pkgs/by-name/fr/fribidi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/fribidi/package.nix b/pkgs/by-name/fr/fribidi/package.nix
index e477ea043979..fa1e16a936fd 100644
--- a/pkgs/by-name/fr/fribidi/package.nix
+++ b/pkgs/by-name/fr/fribidi/package.nix
@@ -77,5 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "fribidi" ];
     maintainers = with lib.maintainers; [ tmarkus ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
   };
 })
