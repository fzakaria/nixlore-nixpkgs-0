From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/open-webui: fix env configuration url
Date: Sat, 11 Apr 2026 13:00:48 +0000
Message-ID: <508961.patch.b94024dbd48d@nixpkgs.nixlore.dev>
In-Reply-To: <508961@nixpkgs.nixlore.dev>
References: <508961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508961/commits/b94024dbd48dcaf532463b7404f38399a924f543
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/open-webui.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/open-webui.nix b/nixos/modules/services/misc/open-webui.nix
index 94e2db3a1f98..827229bc3da9 100644
--- a/nixos/modules/services/misc/open-webui.nix
+++ b/nixos/modules/services/misc/open-webui.nix
@@ -56,7 +56,7 @@ in
         '';
         description = ''
           Extra environment variables for Open-WebUI.
-          For more details see <https://docs.openwebui.com/getting-started>
+          For more details see <https://docs.openwebui.com/reference/env-configuration>
         '';
       };
 
