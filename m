From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kicad-unstable{,-small}: 2026-07-22 -> 2026-10-07
Date: Thu, 08 Oct 2026 00:41:23 +0000
Message-ID: <571559.patch.f86ee1abe34f@nixpkgs.nixlore.dev>
In-Reply-To: <571559@nixpkgs.nixlore.dev>
References: <571559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571559/commits/f86ee1abe34f39ead7b561963d70807a106c941d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kicad/code/kicad/-/compare/6e8e92d84aae47e19af95340c0ce10e040970015...7aaaae9a362605adcbb727fc35adee2e3f6cfd4a
---
 pkgs/by-name/ki/kicad/versions.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index e4b50ba81036..b8929b689972 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -47,23 +47,23 @@
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version = "2026-07-22";
+      version = "2026-10-07";
       src = {
-        rev = "6e8e92d84aae47e19af95340c0ce10e040970015";
-        sha256 = "091q9hk69pn2n6mibdm3729kpr14pi5ya7iw1nss53r59j5c15y8";
+        rev = "7aaaae9a362605adcbb727fc35adee2e3f6cfd4a";
+        sha256 = "1381kr0b16s2b5yphvx588a8y8wdczf1mi2m02d4anfjy0ybwnic";
       };
     };
     libVersion = {
-      version = "2026-07-22";
+      version = "2026-10-07";
       libSources = {
-        symbols.rev = "60d2dc9981920ee40eb5caa4dc01b23f713beca7";
-        symbols.sha256 = "12w7qbqm9wk6b7d8ljdd46afskkqc2aanh8fyf36frwqy1mjfx87";
+        symbols.rev = "e1bb0a65cb243525367c5dc7294665b9fd57fc4d";
+        symbols.sha256 = "056m402jkzz3pl5h2k48ywcqcrivvnhwrpc1rrxblcsmk1psfsxb";
         templates.rev = "3ed4538b0f965d821df63a5fffc4441e723cfe7f";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "2c7f07017725b44b98f30849e1b83e29fed43718";
-        footprints.sha256 = "0jr9q1yrlxbb796wrsrnlplb2a05k3z0g1m1dn3c87cf9ffmlaz0";
-        packages3d.rev = "e9fd30d7cee55a427d26db7aa9ac635e4a5599df";
-        packages3d.sha256 = "1gqqi91g1yynfgmxl5l34g1rg3gjksl54xd1zsgp4kvyi5w50b3r";
+        footprints.rev = "51f8a59ed7d5f3bab9bb296c7b767bb033f3ba4c";
+        footprints.sha256 = "06qc8nkgfd5301bzqqiqwg44g6pgjn0i9gp8j4585ay1vfd19ab4";
+        packages3d.rev = "8d4070daa0fa3f7a7f3c176f4ca7bffc4df392be";
+        packages3d.sha256 = "1q9jdrqcbxypy5zw50ganhkri71pq796ghxx3b10pin0300d1lwl";
       };
     };
   };
