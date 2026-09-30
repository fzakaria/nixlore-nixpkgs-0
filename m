From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] poppler: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:29 +0000
Message-ID: <568700.patch.2bdae75f5a96@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/2bdae75f5a9650a1dea2110296bdd093d418537d
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poppler/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index 7313f9c8eda0..c5a75c8c1ae5 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -224,5 +224,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals (!minimal) [ "poppler-cpp" ]
     ++ lib.optionals introspectionSupport [ "poppler-glib" ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "freedesktop" finalAttrs.version;
   };
 })
