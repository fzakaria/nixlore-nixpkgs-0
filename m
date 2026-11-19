From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pelican-panel: disable update feature
Date: Thu, 19 Nov 2026 20:22:39 +0000
Message-ID: <590581.patch.6bc78439fa1e@nixpkgs.nixlore.dev>
In-Reply-To: <590581@nixpkgs.nixlore.dev>
References: <590581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590581/commits/6bc78439fa1ec89e7f17dfa793ec2c2db688ce07
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index a5aa38fb64a7..e1cdb6d269c4 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -36,6 +36,8 @@ let
     APP_INSTALLED = true;
     APP_URL = cfg.domain;
 
+    PANEL_DASHBOARD_UPDATE_ENABLED = false;
+
     DB_DATABASE = "pelican";
     DB_USERNAME = "pelican";
     DB_CONNECTION = cfg.database.type;
