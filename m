From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sensu-go: remove myself from maintainers
Date: Mon, 29 Jun 2026 21:10:41 +0000
Message-ID: <536804.patch.6ac6e6b99c99@nixpkgs.nixlore.dev>
In-Reply-To: <536804@nixpkgs.nixlore.dev>
References: <536804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536804/commits/6ac6e6b99c9952f4b5b64b8bbb3bc2c2a7055967
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bbadd97bb750e6664f665efda41e38baff070d2c)
---
 pkgs/servers/monitoring/sensu-go/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/sensu-go/default.nix b/pkgs/servers/monitoring/sensu-go/default.nix
index 8975d692ac0f..4d22d70744d6 100644
--- a/pkgs/servers/monitoring/sensu-go/default.nix
+++ b/pkgs/servers/monitoring/sensu-go/default.nix
@@ -46,7 +46,6 @@ let
         license = lib.licenses.mit;
         maintainers = with lib.maintainers; [
           thefloweringash
-          teutat3s
         ];
       };
     };
