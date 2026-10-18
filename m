From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] php85Extensions.tideways: don't reference php82
Date: Sun, 18 Oct 2026 21:40:51 +0000
Message-ID: <575757.patch.fb1c70096d29@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/fb1c70096d29a1adfb7b8a42c9e5edb696d5542f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/tideways/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/tideways/default.nix b/pkgs/development/php-packages/tideways/default.nix
index 0cb3d7eeb65e..406b7e86054e 100644
--- a/pkgs/development/php-packages/tideways/default.nix
+++ b/pkgs/development/php-packages/tideways/default.nix
@@ -75,7 +75,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           fi
 
           for platform in ${lib.escapeShellArgs finalAttrs.meta.platforms}; do
-            update-source-version "php82Extensions.tideways" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
+            update-source-version "php85Extensions.tideways" "$NEW_VERSION" --ignore-same-version --source-key="sources.$platform"
           done
         '';
       }
