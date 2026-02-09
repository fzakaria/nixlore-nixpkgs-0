From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] yo: adopted by chillcicada
Date: Mon, 09 Feb 2026 03:07:46 +0000
Message-ID: <488571.patch.3ffa4a0ec1a2@nixpkgs.nixlore.dev>
In-Reply-To: <488571@nixpkgs.nixlore.dev>
References: <488571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488571/commits/3ffa4a0ec1a20f9af86f9c0095d70afaaef0d263
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yo/yo/package.nix b/pkgs/by-name/yo/yo/package.nix
index a2454402a003..f8dd66a02a15 100644
--- a/pkgs/by-name/yo/yo/package.nix
+++ b/pkgs/by-name/yo/yo/package.nix
@@ -31,6 +31,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/yeoman/yo";
     license = lib.licenses.bsd2;
     mainProgram = "yo";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ chillcicada ];
   };
 })
