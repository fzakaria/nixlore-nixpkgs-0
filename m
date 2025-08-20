From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ci/treefmt: enable biome for doc/
Date: Wed, 20 Aug 2025 14:35:45 +0000
Message-ID: <435283.patch.1304c547d836@nixpkgs.nixlore.dev>
In-Reply-To: <435283@nixpkgs.nixlore.dev>
References: <435283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435283/commits/1304c547d8365d89757fbd7e1ead5993e3bc2366
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f668934bfdfa2a8069c7dc250c7d00daff44eef1)
---
 ci/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/default.nix b/ci/default.nix
index 0b24da8f170c..0aeb2356e9ae 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -54,7 +54,7 @@ let
           settings.json.formatter.enabled = false;
         };
         settings.formatter.biome.excludes = [
-          "doc/*"
+          "*.min.js"
           "pkgs/*"
         ];
 
