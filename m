From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kid3: add tallesCoelho as maintainer
Date: Tue, 04 Aug 2026 18:03:44 +0000
Message-ID: <549234.patch.96d8575c2ed7@nixpkgs.nixlore.dev>
In-Reply-To: <549234@nixpkgs.nixlore.dev>
References: <549234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549234/commits/96d8575c2ed72e7360cf01cae1b65bc764d98068
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c66e06395968153f878fb9131ece5f098faace38)
---
 pkgs/by-name/ki/kid3/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kid3/package.nix b/pkgs/by-name/ki/kid3/package.nix
index 83bc340d5d28..7d47f18cb50a 100644
--- a/pkgs/by-name/ki/kid3/package.nix
+++ b/pkgs/by-name/ki/kid3/package.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
         "kid3"
       else
         "kid3-cli";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tallesCoelho ];
     platforms = lib.platforms.linux;
   };
 })
