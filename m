From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] fondu: use https for sources
Date: Wed, 04 Mar 2026 13:15:06 +0000
Message-ID: <496560.patch.d47e4ce81092@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/d47e4ce81092888913dfe9c796ea8ccc07a3149c
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/fo/fondu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fondu/package.nix b/pkgs/by-name/fo/fondu/package.nix
index f4094ef60f69..984600836a62 100644
--- a/pkgs/by-name/fo/fondu/package.nix
+++ b/pkgs/by-name/fo/fondu/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "fondu";
 
   src = fetchurl {
-    url = "http://fondu.sourceforge.net/fondu_src-${finalAttrs.version}.tgz";
+    url = "https://fondu.sourceforge.net/fondu_src-${finalAttrs.version}.tgz";
     sha256 = "152prqad9jszjmm4wwqrq83zk13ypsz09n02nrk1gg0fcxfm7fr2";
   };
 
