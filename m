From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] polkit: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:27 +0000
Message-ID: <568700.patch.7fdd8226404a@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/7fdd8226404a7a12810d415f92f03986aa33bb38
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index 381463f368af..37d37e57400f 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -201,5 +201,6 @@ stdenv.mkDerivation (finalAttrs: {
       lib.systems.inspect.platformPatterns.isStatic
     ];
     teams = [ lib.teams.freedesktop ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "polkit_project" finalAttrs.version;
   };
 })
