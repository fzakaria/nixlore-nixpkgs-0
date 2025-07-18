From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-webui: fix env configuration url
Date: Fri, 18 Jul 2025 11:51:07 +0000
Message-ID: <426351.patch.4d12980c748e@nixpkgs.nixlore.dev>
In-Reply-To: <426351@nixpkgs.nixlore.dev>
References: <426351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426351/commits/4d12980c748e9c686c3acb8d372dd33386c9c35b
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/open-webui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index 521aacd39939..3bf8c0dcba3b 100644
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
 
