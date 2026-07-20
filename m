From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libssh2: remove SuperSandro2000 as maintainer
Date: Mon, 20 Jul 2026 18:45:05 +0000
Message-ID: <543937.patch.19c05bc5b549@nixpkgs.nixlore.dev>
In-Reply-To: <543937@nixpkgs.nixlore.dev>
References: <543937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543937/commits/19c05bc5b549b436bd25fcd136d3af9d0bc964dc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/543937#pullrequestreview-4745170669
---
 pkgs/by-name/li/libssh2/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index cbe3942ae80e..4237f6d421fa 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -95,6 +95,5 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.libssh2.org";
     platforms = lib.platforms.all;
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
 })
