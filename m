From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.pinnwand: use nspawn container
Date: Sun, 24 May 2026 11:15:40 +0000
Message-ID: <523595.patch.27c670ba5733@nixpkgs.nixlore.dev>
In-Reply-To: <523595@nixpkgs.nixlore.dev>
References: <523595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523595/commits/27c670ba57336d4c2911291062bb232fe153ea9b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pinnwand.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pinnwand.nix b/nixos/tests/pinnwand.nix
index e7e62ee7dacc..f14a22f76686 100644
--- a/nixos/tests/pinnwand.nix
+++ b/nixos/tests/pinnwand.nix
@@ -12,7 +12,7 @@ in
     maintainers = [ hexa ];
   };
 
-  nodes = {
+  containers = {
     server =
       { config, ... }:
       {
