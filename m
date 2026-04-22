From: "rojfc" <frecklesses@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-webui: fix env configuration url
Date: Wed, 22 Apr 2026 20:28:24 +0000
Message-ID: <512518.patch.db5eb29070d2@nixpkgs.nixlore.dev>
In-Reply-To: <512518@nixpkgs.nixlore.dev>
References: <512518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512518/commits/db5eb29070d2076c8948deef16ee055c1e78f26c
X-GitHub-Login: rojfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/open-webui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index bce6d68047f8..94e2db3a1f98 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -56,7 +56,7 @@ in
         '';
         description = ''
           Extra environment variables for Open-WebUI.
-          For more details see <https://docs.openwebui.com/getting-started/env-configuration>
+          For more details see <https://docs.openwebui.com/getting-started>
         '';
       };
 
