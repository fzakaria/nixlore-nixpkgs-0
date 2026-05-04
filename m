From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/61] nixosTests.amazon-init: Fix hostname
Date: Mon, 04 May 2026 20:33:48 +0000
Message-ID: <516623.patch.6323489f8025@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/6323489f80256ac5984b3ed3454090698c1ad438
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/amazon-init-shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/amazon-init-shell.nix b/nixos/tests/amazon-init-shell.nix
index e051faa4e2f1..1ab441c40d6c 100644
--- a/nixos/tests/amazon-init-shell.nix
+++ b/nixos/tests/amazon-init-shell.nix
@@ -15,7 +15,7 @@
   meta = with lib.maintainers; {
     maintainers = [ urbas ];
   };
-  nodes.machine = {
+  nodes.unnamed = {
     imports = [
       ../modules/profiles/headless.nix
       ../modules/virtualisation/amazon-init.nix
