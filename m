From: "igor-semyonov" <85591519+igor-semyonov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update open-webui.nix
Date: Thu, 02 Oct 2025 02:34:38 +0000
Message-ID: <447882.patch.00d1e57e7c53@nixpkgs.nixlore.dev>
In-Reply-To: <447882@nixpkgs.nixlore.dev>
References: <447882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447882/commits/00d1e57e7c53c74a658aba6de18bd6e3ad36c6f3
X-GitHub-Login: igor-semyonov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed broken link to environment variable configuration page.
---
 nixos/modules/services/misc/open-webui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index b848a2a61eae..bce6d68047f8 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -56,7 +56,7 @@ in
         '';
         description = ''
           Extra environment variables for Open-WebUI.
-          For more details see <https://docs.openwebui.com/getting-started/advanced-topics/env-configuration/>
+          For more details see <https://docs.openwebui.com/getting-started/env-configuration>
         '';
       };
 
