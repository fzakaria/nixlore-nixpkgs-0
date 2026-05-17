From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.snapcast: migrate to nspawn container
Date: Sun, 17 May 2026 23:24:43 +0000
Message-ID: <521397.patch.0b1bfad9b94c@nixpkgs.nixlore.dev>
In-Reply-To: <521397@nixpkgs.nixlore.dev>
References: <521397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521397/commits/0b1bfad9b94cb44a863e83acd4ba9057dd5deb45
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/snapcast.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/snapcast.nix b/nixos/tests/snapcast.nix
index b7b3ded22394..db2c5331fe02 100644
--- a/nixos/tests/snapcast.nix
+++ b/nixos/tests/snapcast.nix
@@ -17,7 +17,7 @@ in
     maintainers = [ hexa ];
   };
 
-  nodes = {
+  containers = {
     server = {
       services.snapserver = {
         enable = true;
