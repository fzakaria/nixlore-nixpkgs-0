From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.postfix-tlspol: use nspawn container
Date: Sun, 24 May 2026 13:50:30 +0000
Message-ID: <523620.patch.ff6703771dd7@nixpkgs.nixlore.dev>
In-Reply-To: <523620@nixpkgs.nixlore.dev>
References: <523620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523620/commits/ff6703771dd75a790b94d545d71b1508209c0cf6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fbc588f146aa3dca889d4abfa61fb0bd594b2f5c)
---
 nixos/tests/postfix-tlspol.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/postfix-tlspol.nix b/nixos/tests/postfix-tlspol.nix
index d4f9f69d9bb5..d1af9877adb3 100644
--- a/nixos/tests/postfix-tlspol.nix
+++ b/nixos/tests/postfix-tlspol.nix
@@ -7,7 +7,7 @@
 
   meta.maintainers = with lib.maintainers; [ hexa ];
 
-  nodes.machine = {
+  containers.machine = {
     services.postfix.enable = true;
     services.postfix-tlspol.enable = true;
 
