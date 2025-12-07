From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-webui: fix env configuration url
Date: Sun, 07 Dec 2025 12:44:47 +0000
Message-ID: <468663.patch.49ba51f7a346@nixpkgs.nixlore.dev>
In-Reply-To: <468663@nixpkgs.nixlore.dev>
References: <468663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468663/commits/49ba51f7a346bdf73d94744356624807754d2afd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d12980c748e9c686c3acb8d372dd33386c9c35b)
---
 nixos/modules/services/misc/open-webui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index 78f0be5afe9a..3253e8a1a591 100644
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
 
