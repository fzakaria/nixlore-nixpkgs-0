From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] folia-major: add moraxyc as maintainer
Date: Sat, 31 Oct 2026 20:47:42 +0000
Message-ID: <581532.patch.23c862290ba9@nixpkgs.nixlore.dev>
In-Reply-To: <581532@nixpkgs.nixlore.dev>
References: <581532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581532/commits/23c862290ba9e524623d45146b7c771873297c44
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folia-major/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 33efe66ae568..30bee31437eb 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -187,7 +187,10 @@ buildNpmPackage (finalAttrs: {
       binaryNativeCode
     ];
     mainProgram = "folia-major";
-    maintainers = with lib.maintainers; [ chillcicada ];
+    maintainers = with lib.maintainers; [
+      chillcicada
+      moraxyc
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
