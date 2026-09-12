From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nordvpn: add novalkun to maintainers
Date: Sat, 12 Sep 2026 13:26:11 +0000
Message-ID: <562592.patch.68ad694ab277@nixpkgs.nixlore.dev>
In-Reply-To: <562592@nixpkgs.nixlore.dev>
References: <562592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562592/commits/68ad694ab2775940487bd8bb09777eef471c8676
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index b38d75dd519d..ede695808945 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -166,6 +166,9 @@ in
 
   meta = {
     doc = ./nordvpn.md;
-    maintainers = with lib.maintainers; [ different-error ];
+    maintainers = with lib.maintainers; [
+      different-error
+      novalkun
+    ];
   };
 }
