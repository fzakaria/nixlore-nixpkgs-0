From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixosTests.evcc: use nspawn container
Date: Sun, 24 May 2026 13:50:28 +0000
Message-ID: <523620.patch.bd507c09ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <523620@nixpkgs.nixlore.dev>
References: <523620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523620/commits/bd507c09ea4f5c184c151e3106f91cea69f3f833
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 043c78f15555726b7a65c9d63b83e2a26155a2e0)
---
 nixos/tests/evcc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/evcc.nix b/nixos/tests/evcc.nix
index 589c8b55843c..24afd1671c8e 100644
--- a/nixos/tests/evcc.nix
+++ b/nixos/tests/evcc.nix
@@ -7,7 +7,7 @@ in
   name = "evcc";
   meta.maintainers = with lib.maintainers; [ hexa ];
 
-  nodes = {
+  containers = {
     machine = {
       services.evcc = {
         enable = true;
