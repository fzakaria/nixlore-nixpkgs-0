From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] ir-lv2: fix homepage
Date: Fri, 25 Sep 2026 22:33:59 +0000
Message-ID: <566991.patch.f82a025716af@nixpkgs.nixlore.dev>
In-Reply-To: <566991@nixpkgs.nixlore.dev>
References: <566991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566991/commits/f82a025716af70ca9a3aa65cc51d4f7ac50b9cca
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ir-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/ir-lv2/package.nix b/pkgs/by-name/ir/ir-lv2/package.nix
index 4cf18e18afbf..7ad02d12b1e9 100644
--- a/pkgs/by-name/ir/ir-lv2/package.nix
+++ b/pkgs/by-name/ir/ir-lv2/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://factorial.hu/plugins/lv2/ir";
+    homepage = "https://tomscii.sig7.se/plugins/ir.lv2/";
     description = "Low-latency, realtime, high performance signal convolver especially for creating reverb effects.";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.magnetophon ];
