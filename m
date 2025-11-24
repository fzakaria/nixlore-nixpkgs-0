From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gotenberg: remove self from maintainers
Date: Mon, 24 Nov 2025 19:31:01 +0000
Message-ID: <464667.patch.d4cd2a2ca9b0@nixpkgs.nixlore.dev>
In-Reply-To: <464667@nixpkgs.nixlore.dev>
References: <464667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464667/commits/d4cd2a2ca9b068a1a6147abc68947a42d7df5f45
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gotenberg.nix | 2 --
 nixos/tests/gotenberg.nix                 | 1 -
 2 files changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
index 542aa342e5d6..b2515f4f2af9 100644
--- a/nixos/modules/services/misc/gotenberg.nix
+++ b/nixos/modules/services/misc/gotenberg.nix
@@ -351,6 +351,4 @@ in
       // optionalAttrs (cfg.environmentFile != null) { EnvironmentFile = cfg.environmentFile; };
     };
   };
-
-  meta.maintainers = with lib.maintainers; [ pyrox0 ];
 }
diff --git a/nixos/tests/gotenberg.nix b/nixos/tests/gotenberg.nix
index 05b326996aa6..fc1cdc12bfd4 100644
--- a/nixos/tests/gotenberg.nix
+++ b/nixos/tests/gotenberg.nix
@@ -2,7 +2,6 @@
 
 {
   name = "gotenberg";
-  meta.maintainers = with lib.maintainers; [ pyrox0 ];
 
   nodes.machine = {
     services.gotenberg = {
