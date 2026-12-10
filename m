From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp: 1.126.1 -> 1.126.2
Date: Thu, 10 Dec 2026 15:17:15 +0000
Message-ID: <600371.patch.e6d804919537@nixpkgs.nixlore.dev>
In-Reply-To: <600371@nixpkgs.nixlore.dev>
References: <600371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600371/commits/e6d80491953784abdce105ed1b56ea6444f803c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index fd4765d15c48..fc6ce6ceda5d 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -170,13 +170,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.126.1";
+  version = "1.126.2";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GDiyf+S2Eho3jKl6DNDPe46rBfGLVj9tppBLb91kDWs=";
+    hash = "sha256-wEfv330fyqcRu9InDhIimYvRvkAZOs5qiuax/GovVmE=";
   };
 
   __structuredAttrs = true;
