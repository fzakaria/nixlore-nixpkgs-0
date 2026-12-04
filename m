From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] nixos/tests/mailcatcher: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:30 +0000
Message-ID: <597674.patch.a781baea41e7@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/a781baea41e7e5f0fff3ae7c5368b09110c81e70
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mailcatcher.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/mailcatcher.nix b/nixos/tests/mailcatcher.nix
index 376b739abd03..f1155bb6652b 100644
--- a/nixos/tests/mailcatcher.nix
+++ b/nixos/tests/mailcatcher.nix
@@ -1,8 +1,7 @@
-{ lib, ... }:
+{ ... }:
 
 {
   name = "mailcatcher";
-  meta.maintainers = [ lib.maintainers.aanderse ];
 
   nodes.machine =
     { pkgs, ... }:
