From: "bas" <github.plated100@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/autobrr: add av-gal as maintainer
Date: Sat, 29 Nov 2025 16:42:42 +0000
Message-ID: <466312.patch.3707d70bcbaf@nixpkgs.nixlore.dev>
In-Reply-To: <466312@nixpkgs.nixlore.dev>
References: <466312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466312/commits/3707d70bcbaf5b9c42e2470cd928f6b4616544c8
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/autobrr.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
index 9ea4cef85ac5..466ffe70cf20 100644
--- a/nixos/modules/services/misc/autobrr.nix
+++ b/nixos/modules/services/misc/autobrr.nix
@@ -83,4 +83,6 @@ in
 
     networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.settings.port ]; };
   };
+
+  meta.maintainers = with lib.maintainers; [ av-gal ];
 }
