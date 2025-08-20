From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ci/treefmt: enable biome for doc/
Date: Wed, 20 Aug 2025 13:07:33 +0000
Message-ID: <435259.patch.f668934bfdfa@nixpkgs.nixlore.dev>
In-Reply-To: <435259@nixpkgs.nixlore.dev>
References: <435259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435259/commits/f668934bfdfa2a8069c7dc250c7d00daff44eef1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
