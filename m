From: "Mershl" <mweires@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] yaru-theme: add maintainer mershl
Date: Fri, 31 Jul 2026 15:21:48 +0000
Message-ID: <547796.patch.184408a04a87@nixpkgs.nixlore.dev>
In-Reply-To: <547796@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796/commits/184408a04a87d211db055f6fab2931f8ad6ce3a5
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaru-theme/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
index 98227b06aa43..a3427391d77f 100644
--- a/pkgs/by-name/ya/yaru-theme/package.nix
+++ b/pkgs/by-name/ya/yaru-theme/package.nix
@@ -56,6 +56,9 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl3Only
     ];
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ moni ];
+    maintainers = with lib.maintainers; [
+      mershl
+      moni
+    ];
   };
 })
