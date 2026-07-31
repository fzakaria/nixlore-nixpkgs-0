From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] banjorecomp: 1.0.1 -> 1.0.2
Date: Fri, 31 Jul 2026 22:39:51 +0000
Message-ID: <547917.patch.d10c5164c0ae@nixpkgs.nixlore.dev>
In-Reply-To: <547917@nixpkgs.nixlore.dev>
References: <547917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547917/commits/d10c5164c0ae88007754ffeecd02a531ceb8f691
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BanjoRecomp/BanjoRecomp/releases/tag/v1.0.2
---
 pkgs/by-name/ba/banjorecomp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/banjorecomp/package.nix b/pkgs/by-name/ba/banjorecomp/package.nix
index 113cfd35151d..398a5df3a2bc 100644
--- a/pkgs/by-name/ba/banjorecomp/package.nix
+++ b/pkgs/by-name/ba/banjorecomp/package.nix
@@ -42,13 +42,13 @@ in
 
 llvmPackages_21.stdenv.mkDerivation (finalAttrs: {
   pname = "banjorecomp";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "BanjoRecomp";
     repo = "BanjoRecomp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QIiSjwA0iyoGTaeKANah6WhTUwPGXv1qR26kTdg7OqU=";
+    hash = "sha256-GGV3L60Z0ivkWOoJnqK2Hx5q1EVUsbE2D5jHPAW3Cy0=";
     fetchSubmodules = true;
   };
 
