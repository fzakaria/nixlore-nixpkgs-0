From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teams/swift: ping during Feature Freeze announcements on releases
Date: Fri, 09 Oct 2026 04:01:15 +0000
Message-ID: <571976.patch.db4e027be563@nixpkgs.nixlore.dev>
In-Reply-To: <571976@nixpkgs.nixlore.dev>
References: <571976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571976/commits/db4e027be563ca390fadcb46ea036e80cbd6136c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 47b3b8f6ae60..943dedca55f1 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -760,6 +760,7 @@ with lib.maintainers;
     ];
     scope = "Maintain Swift compiler suite for NixOS.";
     shortName = "Swift";
+    enableFeatureFreezePing = true;
   };
 
   systemd = {
