From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] boa: add iamanaws as maintainer
Date: Sat, 30 May 2026 20:53:25 +0000
Message-ID: <526126.patch.de5637b622f5@nixpkgs.nixlore.dev>
In-Reply-To: <526126@nixpkgs.nixlore.dev>
References: <526126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526126/commits/de5637b622f5b3653d29003e2dafacce349866c0
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boa/package.nix b/pkgs/by-name/bo/boa/package.nix
index 2022be0563db..ad145f0e2c1c 100644
--- a/pkgs/by-name/bo/boa/package.nix
+++ b/pkgs/by-name/bo/boa/package.nix
@@ -48,6 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit # or
       unlicense
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
   };
 })
