From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] migu: fix homepage
Date: Sat, 26 Sep 2026 10:25:17 +0000
Message-ID: <567137.patch.bbc697e154c8@nixpkgs.nixlore.dev>
In-Reply-To: <567137@nixpkgs.nixlore.dev>
References: <567137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567137/commits/bbc697e154c8153af09193fb14a9c25471eda8cb
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/migu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/migu/package.nix b/pkgs/by-name/mi/migu/package.nix
index 5fb44d845a19..b02bd08e03e1 100644
--- a/pkgs/by-name/mi/migu/package.nix
+++ b/pkgs/by-name/mi/migu/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "High-quality Japanese font based on modified M+ fonts and IPA fonts";
-    homepage = "http://mix-mplus-ipa.osdn.jp/migu/";
+    homepage = "https://itouhiro.github.io/mixfont-mplus-ipa/migu/";
     license = lib.licenses.ipa;
     maintainers = [ lib.maintainers.mikoim ];
   };
