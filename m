From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] storm: 2.8.3 -> 2.8.8
Date: Sun, 08 Mar 2026 00:35:39 +0000
Message-ID: <497747.patch.0fb50ae6aaf9@nixpkgs.nixlore.dev>
In-Reply-To: <497747@nixpkgs.nixlore.dev>
References: <497747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497747/commits/0fb50ae6aaf988509ce0b15f04ee0be7873abb49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/storm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/storm/package.nix b/pkgs/by-name/st/storm/package.nix
index 4036b8eca772..801a872f5a15 100644
--- a/pkgs/by-name/st/storm/package.nix
+++ b/pkgs/by-name/st/storm/package.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-storm";
-  version = "2.8.3";
+  version = "2.8.8";
   name = "${finalAttrs.pname}-${finalAttrs.version}";
 
   src = fetchurl {
     url = "mirror://apache/storm/${finalAttrs.name}/${finalAttrs.name}.tar.gz";
-    hash = "sha256-W7a/4vJgGhiAxk0l+1jY+38Mpz8WOLodhlW6l6nQHEc=";
+    hash = "sha256-FwkiFxunKmWfe8XNaGNrPz5U0ggDKpv56gEUL+XOJMI=";
   };
 
   nativeBuildInputs = [
