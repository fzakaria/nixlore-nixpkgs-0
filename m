From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] goupile: 3.12.9 -> 3.12.10
Date: Sat, 07 Nov 2026 17:48:13 +0000
Message-ID: <584605.patch.eb321aebd970@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/eb321aebd9705dcacdffe6eee73ba4c59bb7cca3
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9988a01ad08fb2aaa31c41824471fa322f50b326)
---
 pkgs/by-name/go/goupile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
index 39ece9ce298c..5480a23d18ba 100644
--- a/pkgs/by-name/go/goupile/package.nix
+++ b/pkgs/by-name/go/goupile/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "goupile";
-  version = "3.12.9";
+  version = "3.12.10";
 
   # https://github.com/Koromix/rygel/tags
   src = fetchFromGitHub {
     owner = "Koromix";
     repo = "rygel";
     tag = "goupile/${finalAttrs.version}";
-    hash = "sha256-VBphauxPRESpgzAyBAqScMq0fluvzgTbSAdfrdUV64w=";
+    hash = "sha256-rqixX9OrmDM3Kh/Zmr46OruOpB+M2b40CsfE2NaB+W4=";
   };
 
   nativeBuildInputs = [
