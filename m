From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncnn: 20250503 -> 20261020
Date: Tue, 16 Sep 2025 06:25:27 +0000
Message-ID: <443347.patch.bba26efd9eb0@nixpkgs.nixlore.dev>
In-Reply-To: <443347@nixpkgs.nixlore.dev>
References: <443347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443347/commits/bba26efd9eb07a1f9f34a3a8ead287fb47a0a469
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncnn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncnn/package.nix b/pkgs/by-name/nc/ncnn/package.nix
index f26d52a0b6fd..a861c59b224e 100644
--- a/pkgs/by-name/nc/ncnn/package.nix
+++ b/pkgs/by-name/nc/ncnn/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncnn";
-  version = "20250503";
+  version = "20261020";
 
   src = fetchFromGitHub {
     owner = "Tencent";
     repo = "ncnn";
     tag = finalAttrs.version;
-    hash = "sha256-7wktoeei16QaPdcxVVS25sZYPhTQMEq9PjaHBwm5Eas=";
+    hash = "sha256-6g2oWgBCdsFlWLP1n84z6TK24kazXLDKmYRXSRF/DVk=";
   };
 
   patches = [ ./cmakelists.patch ];
