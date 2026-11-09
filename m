From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: 1.7.5 -> 1.7.6
Date: Mon, 09 Nov 2026 08:20:57 +0000
Message-ID: <585312.patch.5037fbe5092c@nixpkgs.nixlore.dev>
In-Reply-To: <585312@nixpkgs.nixlore.dev>
References: <585312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585312/commits/5037fbe5092c40569bf0fbcfad0046a53936b68e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunspell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 5addf391fe39..5141ebfba1a4 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hunspell";
-  version = "1.7.5";
+  version = "1.7.6";
 
   outputs = [
     "bin"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hunspell";
     repo = "hunspell";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K7r7t1ZIy1/LD1c24hpPEG8/+M9lmuwo2yVJ08I3YPE=";
+    hash = "sha256-eDe1ID/PKN3UJOHj+27RJgbnGQnCZ5KKz5NaHVYrffw=";
   };
 
   postPatch = ''
