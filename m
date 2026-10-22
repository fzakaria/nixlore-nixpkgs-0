From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: fix config example url
Date: Thu, 22 Oct 2026 08:54:57 +0000
Message-ID: <577251.patch.d0ffd00fd9f2@nixpkgs.nixlore.dev>
In-Reply-To: <577251@nixpkgs.nixlore.dev>
References: <577251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577251/commits/d0ffd00fd9f2daa3363f8dcd2eac1f5f74c4340c
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/llama-swap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/llama-swap.nix b/nixos/modules/services/networking/llama-swap.nix
index 0a838afd155f..8cd00e570572 100644
--- a/nixos/modules/services/networking/llama-swap.nix
+++ b/nixos/modules/services/networking/llama-swap.nix
@@ -95,7 +95,7 @@ in
     settings = lib.mkOption {
       type = lib.types.submodule { freeformType = settingsFormat.type; };
       description = ''
-        llama-swap configuration. Refer to the [llama-swap example configuration](https://github.com/mostlygeek/llama-swap/blob/main/config.example.yaml)
+        llama-swap configuration. Refer to the [llama-swap example configuration](https://github.com/mostlygeek/llama-swap/blob/main/docs/config.example.yaml)
         for details on supported values.
       '';
       example = lib.literalExpression ''
