From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/miniupnpd: add liff as maintainer
Date: Wed, 23 Sep 2026 14:48:47 +0000
Message-ID: <566225.patch.8cb9156f4a4a@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/8cb9156f4a4a628240a1c0a46820647c1ace798e
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/miniupnpd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index c723ff16d3cd..4a0b371ba13a 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -132,4 +132,6 @@ in
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [ liff ];
 }
