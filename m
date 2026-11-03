From: "Diogo" <52360869+diogomdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainer: drop diogomdp from bun pkg
Date: Tue, 03 Nov 2026 09:51:55 +0000
Message-ID: <582616.patch.80934a4ebc23@nixpkgs.nixlore.dev>
In-Reply-To: <582616@nixpkgs.nixlore.dev>
References: <582616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582616/commits/80934a4ebc2360e58cc52992bfbd3ad9a85065a4
X-GitHub-Login: diogomdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 2b9eb4d06e85..7e2c940ffbae 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -117,7 +117,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       jk
       thilobillerbeck
       cdmistman
-      diogomdp
     ];
     platforms = builtins.attrNames finalAttrs.passthru.sources;
     # Broken for Musl at 2024-01-13, tracking issue:
