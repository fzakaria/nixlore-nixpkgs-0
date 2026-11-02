From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goupile: 3.12.9 -> 3.12.10
Date: Mon, 02 Nov 2026 11:35:53 +0000
Message-ID: <582195.patch.9988a01ad08f@nixpkgs.nixlore.dev>
In-Reply-To: <582195@nixpkgs.nixlore.dev>
References: <582195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582195/commits/9988a01ad08fb2aaa31c41824471fa322f50b326
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
