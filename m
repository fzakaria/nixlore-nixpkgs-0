From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusePackages: remove from search
Date: Tue, 26 Aug 2025 17:19:34 +0000
Message-ID: <437198.patch.8d06bf2c190d@nixpkgs.nixlore.dev>
In-Reply-To: <437198@nixpkgs.nixlore.dev>
References: <437198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437198/commits/8d06bf2c190d65665b0e0f22b404ff070b74218d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/packages-config.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index bb65f5ecdc2f..2610630272ef 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -11,7 +11,6 @@
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
       inherit (super)
-        fusePackages
         gns3Packages
         haskellPackages
         platformioPackages
