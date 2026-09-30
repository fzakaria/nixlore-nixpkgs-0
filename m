From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] pango: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:43 +0000
Message-ID: <568700.patch.c19de32f1fd1@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/c19de32f1fd1c9a964f6946f218712769fbf640e
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pango/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 0aa38c8eac41..bc34921c7e79 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -142,5 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals x11Support [
       "pangoxft"
     ];
+
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "pango" finalAttrs.version;
   };
 })
