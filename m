From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] source-han-code-jp: fix homepage
Date: Sat, 26 Sep 2026 10:20:34 +0000
Message-ID: <567133.patch.e1aefb68290a@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/e1aefb68290ac4f48726be411e13335f7395c3de
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/source-han-code-jp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/source-han-code-jp/package.nix b/pkgs/by-name/so/source-han-code-jp/package.nix
index 6417ee01db21..d2c2bce4a824 100644
--- a/pkgs/by-name/so/source-han-code-jp/package.nix
+++ b/pkgs/by-name/so/source-han-code-jp/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
     description = "Monospaced Latin font suitable for coding";
     maintainers = with lib.maintainers; [ mt-caret ];
     platforms = with lib.platforms; all;
-    homepage = "https://blogs.adobe.com/CCJKType/2015/06/source-han-code-jp.html";
+    homepage = "https://ccjktype.fonts.adobe.com/2015/06/source-han-code-jp.html";
     license = lib.licenses.ofl;
   };
 }
