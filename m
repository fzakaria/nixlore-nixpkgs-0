From: =?utf-8?q?Nicolas_M=C3=A9meint?= <git@nicomem.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/crowdsec-firewall-bouncer: Add tornax as maintainer
Date: Mon, 06 Apr 2026 17:14:58 +0000
Message-ID: <507322.patch.06e45d6f469f@nixpkgs.nixlore.dev>
In-Reply-To: <507322@nixpkgs.nixlore.dev>
References: <507322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507322/commits/06e45d6f469fa6680c72ff50dcd3988c3c4a7057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05c4d0f86a469651e5cc8fe21e594ff23338a815)
---
 .../modules/services/security/crowdsec-firewall-bouncer.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index 856efd81b483..94a9fcd664ca 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -386,6 +386,9 @@ in
   };
 
   meta = {
-    maintainers = with lib.maintainers; [ nicomem ];
+    maintainers = with lib.maintainers; [
+      nicomem
+      tornax
+    ];
   };
 }
