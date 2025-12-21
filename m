From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2026.1.2 -> 2026.2.1
Date: Sun, 21 Dec 2025 10:38:55 +0000
Message-ID: <472930.patch.4f3ce2709697@nixpkgs.nixlore.dev>
In-Reply-To: <472930@nixpkgs.nixlore.dev>
References: <472930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472930/commits/4f3ce27096975996b29cdadab37ed7be46e46a83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 449301d0bc86..f81c2af48b8d 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -9,20 +9,20 @@
 }:
 
 let
-  version = "2026.1.2";
+  version = "2026.2.1";
 
   product =
     if proEdition then
       {
         productName = "pro";
         productDesktop = "Burp Suite Professional Edition";
-        hash = "sha256-KF6VOXO3IKsysA3SBJJzL+G2yQEVpCQKL6IMYQhYFMc=";
+        hash = "sha256-ZRpwECDKH79C5q/WVsGbO8YqOVqR6aqZvKm1WGwzwH8=";
       }
     else
       {
         productName = "community";
         productDesktop = "Burp Suite Community Edition";
-        hash = "sha256-5LNzF68VhGdWttzZCkw/Ign4x6V4EhU/EHMddeSVirk=";
+        hash = "sha256-pJ+spI8clPUcdE6TVrqKEdSiB1ETRpSDeOYgLgPQ5fI=";
       };
 
   src = fetchurl {
