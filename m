From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mautrix-whatsapp: add SchweGELBin as maintainer
Date: Fri, 08 Aug 2025 13:35:21 +0000
Message-ID: <432012.patch.ed429e656414@nixpkgs.nixlore.dev>
In-Reply-To: <432012@nixpkgs.nixlore.dev>
References: <432012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432012/commits/ed429e656414f90625be6b073b74dad32016be6f
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/mautrix-whatsapp.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
index 560ab71dd063..9bf76e901831 100644
--- a/nixos/modules/services/matrix/mautrix-whatsapp.nix
+++ b/nixos/modules/services/matrix/mautrix-whatsapp.nix
@@ -267,6 +267,7 @@ in
     maintainers = with lib.maintainers; [
       pentane
       frederictobiasc
+      SchweGELBin
     ];
   };
 }
