From: "Neil Shah" <neilhemang@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devin-cli: add nhshah15 as maintainer
Date: Sat, 16 May 2026 22:57:01 +0000
Message-ID: <521115.patch.8c23a814c0e7@nixpkgs.nixlore.dev>
In-Reply-To: <521115@nixpkgs.nixlore.dev>
References: <521115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521115/commits/8c23a814c0e76cd2c8bcfbae4e70cfd0bf4349bd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devin-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/devin-cli/package.nix b/pkgs/by-name/de/devin-cli/package.nix
index e7981aa381a4..22fd3f640376 100644
--- a/pkgs/by-name/de/devin-cli/package.nix
+++ b/pkgs/by-name/de/devin-cli/package.nix
@@ -84,7 +84,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://devin.ai/";
     license = lib.licenses.unfree;
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
-    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    maintainers = with lib.maintainers; [
+      ethancedwards8
+      nhshah15
+    ];
     mainProgram = "devin";
   };
 })
