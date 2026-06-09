From: "ldesgoui" <ldesgoui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/murmur: add ldesgoui as maintainer
Date: Tue, 09 Jun 2026 12:48:29 +0000
Message-ID: <529919.patch.6d544c679c82@nixpkgs.nixlore.dev>
In-Reply-To: <529919@nixpkgs.nixlore.dev>
References: <529919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529919/commits/6d544c679c82b3e1d3f0beb3d804b2230acbf66e
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/murmur.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 1c41396bbb91..3778390e8311 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -479,5 +479,8 @@ in
     '';
   };
 
-  meta.maintainers = with lib.maintainers; [ felixsinger ];
+  meta.maintainers = with lib.maintainers; [
+    felixsinger
+    ldesgoui
+  ];
 }
