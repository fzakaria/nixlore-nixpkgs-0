From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] nixos/_1password-gui: remove extraneous whitespace
Date: Tue, 04 Nov 2025 14:35:15 +0000
Message-ID: <458488.patch.5765b2b4f2bd@nixpkgs.nixlore.dev>
In-Reply-To: <458488@nixpkgs.nixlore.dev>
References: <458488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458488/commits/5765b2b4f2bde1f1acfd49785cf705cb131e4da9
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/_1password-gui.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
index 32b6f998c0b7..cc27e46fcc7d 100644
--- a/nixos/modules/programs/_1password-gui.nix
+++ b/nixos/modules/programs/_1password-gui.nix
@@ -6,9 +6,7 @@
 }:
 
 let
-
   cfg = config.programs._1password-gui;
-
 in
 {
   imports = [
