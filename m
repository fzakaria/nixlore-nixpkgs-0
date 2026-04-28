From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] annotation-mono: 0.2 -> 0.4
Date: Tue, 28 Apr 2026 06:33:00 +0000
Message-ID: <514326.patch.fbed4a375958@nixpkgs.nixlore.dev>
In-Reply-To: <514326@nixpkgs.nixlore.dev>
References: <514326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514326/commits/fbed4a375958ce30157d578ff4f62ec39cacdb40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/annotation-mono/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/annotation-mono/package.nix b/pkgs/by-name/an/annotation-mono/package.nix
index 23cb7cd7211c..f4f9982202e6 100644
--- a/pkgs/by-name/an/annotation-mono/package.nix
+++ b/pkgs/by-name/an/annotation-mono/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "annotation-mono";
-  version = "0.2";
+  version = "0.4";
 
   src = fetchzip {
     url = "https://github.com/qwerasd205/AnnotationMono/releases/download/v${finalAttrs.version}/AnnotationMono_v${finalAttrs.version}.zip";
-    hash = "sha256-81BcPYE4C9kuetiCzgGPl59WO4QkBML7dwAkD1DCCZo=";
+    hash = "sha256-6DEYTYAENNY/5oD9us9f7VtPae/it7qrFC3/UT1J+Qg=";
     stripRoot = false;
   };
 
