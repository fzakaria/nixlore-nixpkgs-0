From: "Dmitriy Kholkin" <ataraxiadev@ataraxiadev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ivpn: remove ataraxiasjel as maintainer
Date: Thu, 21 Aug 2025 17:00:40 +0000
Message-ID: <435616.patch.a511e49d4280@nixpkgs.nixlore.dev>
In-Reply-To: <435616@nixpkgs.nixlore.dev>
References: <435616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435616/commits/a511e49d4280f37523ccc925607e07c69390544a
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ivpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ivpn.nix b/nixos/modules/services/networking/ivpn.nix
index 7bf96d38afbe..0fa46a7e7283 100644
--- a/nixos/modules/services/networking/ivpn.nix
+++ b/nixos/modules/services/networking/ivpn.nix
@@ -57,5 +57,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ ataraxiasjel ];
+  meta.maintainers = with lib.maintainers; [ ];
 }
