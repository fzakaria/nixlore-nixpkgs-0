From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imsprog: update description
Date: Sun, 22 Feb 2026 18:06:56 +0000
Message-ID: <493087.patch.c779e24375c9@nixpkgs.nixlore.dev>
In-Reply-To: <493087@nixpkgs.nixlore.dev>
References: <493087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493087/commits/c779e24375c9ce17de69642dcb5b71f4ea4e1304
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author of the software kindly asked me to update the description.
The new description does a better job at capturing the tool's
capabilities.

Co-authored-by: Hythera <87016780+Hythera@users.noreply.github.com>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/im/imsprog/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
index 63678303c20a..8b7f96fe887c 100644
--- a/pkgs/by-name/im/imsprog/package.nix
+++ b/pkgs/by-name/im/imsprog/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     changelog = "https://github.com/bigbigmdm/IMSProg/releases/tag/v${finalAttrs.version}";
-    description = "Free I2C EEPROM programmer tool for CH341A device";
+    description = "Free I2C, MicroWire and SPI EEPROM/Flash chip programmer tool for CH341A device";
     homepage = "https://github.com/bigbigmdm/IMSProg";
     license = with lib.licenses; [
       gpl3Plus
