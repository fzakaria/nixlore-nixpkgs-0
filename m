From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/nabi: use sessionVariables for graphic settings
Date: Fri, 05 Dec 2025 19:56:21 +0000
Message-ID: <468214.patch.9b5e3e3a5a52@nixpkgs.nixlore.dev>
In-Reply-To: <468214@nixpkgs.nixlore.dev>
References: <468214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468214/commits/9b5e3e3a5a52c2f9a44e628d4d82c717d2857635
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/i18n/input-method/nabi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/nabi.nix b/nixos/modules/i18n/input-method/nabi.nix
index b620c3c297d1..8e544f01ab51 100644
--- a/nixos/modules/i18n/input-method/nabi.nix
+++ b/nixos/modules/i18n/input-method/nabi.nix
@@ -11,7 +11,7 @@ in
   config = lib.mkIf (imcfg.enable && imcfg.type == "nabi") {
     i18n.inputMethod.package = pkgs.nabi;
 
-    environment.variables = {
+    environment.sessionVariables = {
       GTK_IM_MODULE = "nabi";
       QT_IM_MODULE = "nabi";
       XMODIFIERS = "@im=nabi";
