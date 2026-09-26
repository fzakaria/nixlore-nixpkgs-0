From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] tidyp: fix homepage
Date: Sat, 26 Sep 2026 10:26:33 +0000
Message-ID: <567139.patch.65dec2c346d2@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/65dec2c346d2b71cb90ecdde18f23ebde0fd5a64
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidyp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tidyp/package.nix b/pkgs/by-name/ti/tidyp/package.nix
index 2e7ac31337f5..5e21f253dc17 100644
--- a/pkgs/by-name/ti/tidyp/package.nix
+++ b/pkgs/by-name/ti/tidyp/package.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Program that can validate your HTML, as well as modify it to be more clean and standard";
     mainProgram = "tidyp";
-    homepage = "http://tidyp.com/";
+    homepage = "https://github.com/petdance/tidyp";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ pSub ];
     license = lib.licenses.bsd3;
