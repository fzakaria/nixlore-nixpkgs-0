From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/matter-server: use default python3Packages
Date: Sun, 12 Jul 2026 22:16:44 +0000
Message-ID: <541226.patch.b7dd57b33f0e@nixpkgs.nixlore.dev>
In-Reply-To: <541226@nixpkgs.nixlore.dev>
References: <541226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541226/commits/b7dd57b33f0edf1c1cfa0f0e142c768b9275fe7a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/matter-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/matter-server.nix b/nixos/tests/matter-server.nix
index 5aeffaa97b42..ca4d55a161ce 100644
--- a/nixos/tests/matter-server.nix
+++ b/nixos/tests/matter-server.nix
@@ -1,7 +1,7 @@
 { pkgs, lib, ... }:
 
 let
-  chipVersion = pkgs.python311Packages.home-assistant-chip-core.version;
+  chipVersion = pkgs.python3Packages.home-assistant-chip-core.version;
 in
 
 {
