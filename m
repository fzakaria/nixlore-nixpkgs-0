From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/syncthing: add maintainers
Date: Mon, 08 Jun 2026 09:28:41 +0000
Message-ID: <529449.patch.c13c604a7a04@nixpkgs.nixlore.dev>
In-Reply-To: <529449@nixpkgs.nixlore.dev>
References: <529449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529449/commits/c13c604a7a04e9c41524b6330d14a05c266a5197
X-GitHub-Login: Seudonym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/syncthing.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 3ee231fcbc3b..b96718675e15 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -1050,4 +1050,9 @@ in
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [
+    doronbehar
+    seudonym
+  ];
 }
