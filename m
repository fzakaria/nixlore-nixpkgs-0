From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ibus-engines.pinyin: update description
Date: Fri, 09 Oct 2026 04:01:06 +0000
Message-ID: <571975.patch.dc30876ae794@nixpkgs.nixlore.dev>
In-Reply-To: <571975@nixpkgs.nixlore.dev>
References: <571975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571975/commits/dc30876ae794617805cef0f6e2a54e226c5cad4f
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix
index 1905555c6bd8..701bfd341e7d 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-pinyin/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     isIbusEngine = true;
-    description = "PinYin engine for IBus";
+    description = "PinYin engine for IBus (deprecated, new users should switch to ibus-engines.libpinyin)";
     homepage = "https://github.com/ibus/ibus-pinyin";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ azuwis ];
