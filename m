From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] migmix: fix homepage
Date: Sun, 20 Sep 2026 03:08:43 +0000
Message-ID: <565116.patch.42e70a75d2f7@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/42e70a75d2f770fca9f1d7a4f52361a875ea8e44
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/migmix/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/migmix/package.nix b/pkgs/by-name/mi/migmix/package.nix
index 318c94128ed0..5c30e7892b07 100644
--- a/pkgs/by-name/mi/migmix/package.nix
+++ b/pkgs/by-name/mi/migmix/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "High-quality Japanese font based on M+ fonts and IPA fonts";
-    homepage = "http://mix-mplus-ipa.osdn.jp/migmix";
+    homepage = "https://itouhiro.github.io/mixfont-mplus-ipa/migmix/";
     license = lib.licenses.ipa;
     maintainers = [ lib.maintainers.mikoim ];
   };
