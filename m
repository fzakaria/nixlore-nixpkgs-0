From: "Henri Menke" <henri@henrimenke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/vnstat: add hmenke as maintainer
Date: Mon, 27 Apr 2026 14:33:26 +0000
Message-ID: <514050.patch.6d3c620fa6d2@nixpkgs.nixlore.dev>
In-Reply-To: <514050@nixpkgs.nixlore.dev>
References: <514050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514050/commits/6d3c620fa6d2c55014a4f9b9b5d66a26b7c47a09
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/vnstat.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/vnstat.nix b/nixos/modules/services/monitoring/vnstat.nix
index ea7181856c95..4aaa89668c19 100644
--- a/nixos/modules/services/monitoring/vnstat.nix
+++ b/nixos/modules/services/monitoring/vnstat.nix
@@ -74,4 +74,8 @@ in
       };
     };
   };
+
+  meta = {
+    maintainers = with lib.maintainers; [ hmenke ];
+  };
 }
