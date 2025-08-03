From: "Oliver Smith" <ollieparanoid@postmarketos.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] [mobile] mobile.qml: fix whitespace error
Date: Sun, 03 Aug 2025 13:21:48 +0000
Message-ID: <430636.patch.911a27bc4805@nixpkgs.nixlore.dev>
In-Reply-To: <430636@nixpkgs.nixlore.dev>
References: <430636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430636/commits/911a27bc4805c73a9de71d6641923a349a4da591
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
index 0578209311ba..4d2dc33d5d50 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/mobile/mobile.qml
@@ -245,7 +245,7 @@ Page
         if (repeat != pin)
             return validationFailure(errorText,
                                      "The PINs don't match.");
-                             
+
         return validationFailureClear(errorText);
     }
     function validateSshdUsername(username, errorText) {
