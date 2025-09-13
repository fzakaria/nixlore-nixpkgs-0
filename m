From: "Parthiv Krishna" <nixpkgs@parthiv.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] homepage-dashboard: add `parthiv-krishna` to maintainers
Date: Sat, 13 Sep 2025 08:48:26 +0000
Message-ID: <442572.patch.3df6d80063e7@nixpkgs.nixlore.dev>
In-Reply-To: <442572@nixpkgs.nixlore.dev>
References: <442572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442572/commits/3df6d80063e7898b15b43e8563d92cb8ab887915
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/homepage-dashboard.nix             | 2 +-
 pkgs/by-name/ho/homepage-dashboard/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/homepage-dashboard.nix b/nixos/tests/homepage-dashboard.nix
index 35165f650e9d..53e5b113cd02 100644
--- a/nixos/tests/homepage-dashboard.nix
+++ b/nixos/tests/homepage-dashboard.nix
@@ -1,7 +1,7 @@
 { lib, ... }:
 {
   name = "homepage-dashboard";
-  meta.maintainers = with lib.maintainers; [ ];
+  meta.maintainers = with lib.maintainers; [ parthiv-krishna ];
 
   nodes.machine = _: {
     services.homepage-dashboard = {
diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 6428c52261d6..1ae2d7dfe1cd 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "homepage";
     homepage = "https://gethomepage.dev";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [ parthiv-krishna ];
     platforms = lib.platforms.all;
   };
 })
