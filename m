From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] nixos/tests/beanstalkd: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:27 +0000
Message-ID: <597674.patch.a3ae85ffb930@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/a3ae85ffb93059012af982cd9d02db7bfb1b1466
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/beanstalkd.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/beanstalkd.nix b/nixos/tests/beanstalkd.nix
index 587c4c6638b2..c28491a14fbf 100644
--- a/nixos/tests/beanstalkd.nix
+++ b/nixos/tests/beanstalkd.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, ... }:
+{ pkgs, ... }:
 
 let
   pythonEnv = pkgs.python3.withPackages (p: [ p.beanstalkc ]);
@@ -26,7 +26,6 @@ let
 in
 {
   name = "beanstalkd";
-  meta.maintainers = [ lib.maintainers.aanderse ];
 
   nodes.machine =
     { ... }:
