From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] felix86: 26.03 -> 26.04
Date: Fri, 03 Apr 2026 10:29:58 +0000
Message-ID: <506264.patch.db55d2719deb@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/db55d2719debd7f6b54bc6a085fcdfb228f6ddbe
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/felix86/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/felix86/package.nix b/pkgs/by-name/fe/felix86/package.nix
index 1c93f5a9f575..20a53729c324 100644
--- a/pkgs/by-name/fe/felix86/package.nix
+++ b/pkgs/by-name/fe/felix86/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "felix86";
-  version = "26.03";
+  version = "26.04";
 
   src = fetchFromGitHub {
     owner = "OFFTKP";
     repo = "felix86";
     tag = finalAttrs.version;
-    hash = "sha256-A586hVKpS4Z/hZsesTBqpRzYJpaFxatCuBnoIPtoDFI=";
+    hash = "sha256-onhPibvO74yo95zop7EhG+EILn4M70X9ivhS9I+fIBY=";
   };
 
   strictDeps = true;
