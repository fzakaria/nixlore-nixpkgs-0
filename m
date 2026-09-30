From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] postfix: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:40 +0000
Message-ID: <568700.patch.7868a58ecda3@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/7868a58ecda3bc2db5d40b22f2d526912396b6d1
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
index 0a189739b1fb..7ed12dde838b 100644
--- a/pkgs/by-name/po/postfix/package.nix
+++ b/pkgs/by-name/po/postfix/package.nix
@@ -209,5 +209,6 @@ stdenv.mkDerivation (finalAttrs: {
       dotlambda
       lewo
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "postfix" finalAttrs.version;
   };
 })
