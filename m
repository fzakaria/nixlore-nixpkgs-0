From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/vellum: update configuration link
Date: Sat, 22 Aug 2026 15:31:04 +0000
Message-ID: <555427.patch.c2a333393670@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/c2a333393670407f139f75011d86a4bfdf9e8f2d
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/vellum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
index 0f4b418fffa9..ff42399a15b2 100644
--- a/nixos/modules/services/wayland/vellum.nix
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -31,7 +31,7 @@ in
       default = { };
       description = ''
         Configuration options for vellum.
-        See available options at <https://github.com/greyxp1/vellum/blob/master/docs/configuration.md>.
+        See available options at <https://github.com/greyxp1/vellum/blob/master/default-config.toml>.
       '';
       example = {
         default_tool = "arrow";
