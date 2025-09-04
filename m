From: "jopejoe1" <nixpkgs@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusePackages: remove from search (#437198)
Date: Thu, 04 Sep 2025 12:37:42 +0000
Message-ID: <440146.patch.2c8fb092543a@nixpkgs.nixlore.dev>
In-Reply-To: <440146@nixpkgs.nixlore.dev>
References: <440146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440146/commits/2c8fb092543a40762e2bb8c78b1f3bc42770926f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59ed753fffd5d1cbf25a893f3430424c7ae081f3)
---
 pkgs/top-level/packages-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 67fa5a2ec73b..bf1efa961b2f 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -11,7 +11,6 @@
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
       inherit (super)
-        fusePackages
         gns3Packages
         platformioPackages
         rPackages
