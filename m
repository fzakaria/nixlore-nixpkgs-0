From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/kavita: add debtquity as maintainer
Date: Wed, 02 Sep 2026 01:01:01 +0000
Message-ID: <558963.patch.81610d49c6b3@nixpkgs.nixlore.dev>
In-Reply-To: <558963@nixpkgs.nixlore.dev>
References: <558963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558963/commits/81610d49c6b3b648292f1313f77ee1ee40cb68d3
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/kavita.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
index 409a02e8b79b..4ef2e741244c 100644
--- a/nixos/modules/services/web-apps/kavita.nix
+++ b/nixos/modules/services/web-apps/kavita.nix
@@ -162,5 +162,8 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ misterio77 ];
+  meta.maintainers = with lib.maintainers; [
+    misterio77
+    debtquity
+  ];
 }
