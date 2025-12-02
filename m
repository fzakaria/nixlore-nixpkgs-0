From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] nixos/tests/watchdogd: Remove test subcommand invocation
Date: Tue, 02 Dec 2025 21:51:19 +0000
Message-ID: <467283.patch.a186d951a9ed@nixpkgs.nixlore.dev>
In-Reply-To: <467283@nixpkgs.nixlore.dev>
References: <467283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467283/commits/a186d951a9ed6ee74fa29ca5d186b999106f67e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been removed in watchdogd 4.1.
---
 nixos/tests/watchdogd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/watchdogd.nix b/nixos/tests/watchdogd.nix
index 5519ca6fb695..af9c1d5d961c 100644
--- a/nixos/tests/watchdogd.nix
+++ b/nixos/tests/watchdogd.nix
@@ -20,6 +20,5 @@
     machine.wait_for_unit("watchdogd.service")
 
     assert "i6300ESB" in machine.succeed("watchdogctl status")
-    machine.succeed("watchdogctl test")
   '';
 }
