From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homepage-dashboard: add yvnth as maintainer
Date: Wed, 23 Sep 2026 11:07:33 +0000
Message-ID: <566149.patch.7df730a57abb@nixpkgs.nixlore.dev>
In-Reply-To: <566149@nixpkgs.nixlore.dev>
References: <566149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566149/commits/7df730a57abbaaf103f5d043f53a2f0ae61a5172
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/tests/homepage-dashboard: add yvnth as maintainer
---
 nixos/tests/homepage-dashboard.nix             | 5 ++++-
 pkgs/by-name/ho/homepage-dashboard/package.nix | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/homepage-dashboard.nix b/nixos/tests/homepage-dashboard.nix
index d72ebc215295..050c4f48064b 100644
--- a/nixos/tests/homepage-dashboard.nix
+++ b/nixos/tests/homepage-dashboard.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "homepage-dashboard";
-  meta.maintainers = with lib.maintainers; [ parthiv-krishna ];
+  meta.maintainers = with lib.maintainers; [
+    parthiv-krishna
+    yvnth
+  ];
 
   nodes.machine = _: {
     services.homepage-dashboard = {
diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 44fe121fb2aa..8813421b7596 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -130,7 +130,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "homepage";
     homepage = "https://gethomepage.dev";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ parthiv-krishna ];
+    maintainers = with lib.maintainers; [
+      parthiv-krishna
+      yvnth
+    ];
     platforms = lib.platforms.all;
   };
 })
