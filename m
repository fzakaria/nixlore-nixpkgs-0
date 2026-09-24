From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/bulwark: update builtin themes
Date: Thu, 24 Sep 2026 16:17:29 +0000
Message-ID: <566566.patch.44e5332bfe08@nixpkgs.nixlore.dev>
In-Reply-To: <566566@nixpkgs.nixlore.dev>
References: <566566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566566/commits/44e5332bfe08b396f3fdd5469e7329406788cec5
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index f0910d24fa43..916c96a4a832 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -499,6 +499,7 @@ in
           themePolicy =
             let
               builtinThemes = [
+                "builtin-flat-fields"
                 "builtin-qui"
                 "builtin-nord"
                 "builtin-catppuccin"
