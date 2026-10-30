From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kicad{,-small}: 10.0.7 -> 10.0.8
Date: Fri, 30 Oct 2026 05:17:55 +0000
Message-ID: <580809.patch.1e560fb0b5eb@nixpkgs.nixlore.dev>
In-Reply-To: <580809@nixpkgs.nixlore.dev>
References: <580809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580809/commits/1e560fb0b5eb3785834fae545ce37b69441a8d06
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.kicad.org/blog/2026/10/KiCad-10.0.8-Release/
Diff: https://gitlab.com/kicad/code/kicad/-/compare/10.0.7...10.0.8

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ki/kicad/versions.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 096b80e75d59..d72cc6198804 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -3,23 +3,23 @@
 {
   "kicad" = {
     kicadVersion = {
-      version = "10.0.7";
+      version = "10.0.8";
       src = {
-        rev = "93a8a4827b0b2a01a6d1599733e6964e6ea94cf9";
-        sha256 = "0wzv12hrk08rak65kl1la5yj80x1qspssc2a032cc8w1j1cfs0pv";
+        rev = "7aca893cfa151bbf2f04375b686d1b905d583e56";
+        sha256 = "10maf48hvl3mc5rbhwyaiv9ig6pslyj9xzn7xxas1rpdyd22vmjm";
       };
     };
     libVersion = {
-      version = "10.0.7";
+      version = "10.0.8";
       libSources = {
-        symbols.rev = "1b2b42d49bc41559e43f590b084e7fe8f1e7f5fc";
-        symbols.sha256 = "056m402jkzz3pl5h2k48ywcqcrivvnhwrpc1rrxblcsmk1psfsxb";
-        templates.rev = "4648afc6db95e2d4f1fef21274ccf82235cedf1f";
+        symbols.rev = "402e704beb3ed5d6d15f689d31a3273fdce7240f";
+        symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
+        templates.rev = "8adfc177a031f82bd3a6ad20aa08c68f7ab0a06b";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "25a0b01dd7d0f130582e535f368f64a90ecd3f1a";
-        footprints.sha256 = "06qc8nkgfd5301bzqqiqwg44g6pgjn0i9gp8j4585ay1vfd19ab4";
-        packages3d.rev = "dd37eac8d2f52389c61120439c04a6617f11aff5";
-        packages3d.sha256 = "1q9jdrqcbxypy5zw50ganhkri71pq796ghxx3b10pin0300d1lwl";
+        footprints.rev = "99694033651ae651ef44771b0755ebb4c81d63b9";
+        footprints.sha256 = "16fjhdnzwigabr8kh0cm1kgxqy8hcmzdkmaayzb18y1fcax7fda1";
+        packages3d.rev = "52b42dcd8b733a0ac3f1630343058f235e93a3bb";
+        packages3d.sha256 = "10ipxri2qxjhsd1rhy8q9mra8ws5545bb7prniw8wyinxg2s8v7f";
       };
     };
   };
