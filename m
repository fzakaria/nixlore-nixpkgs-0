From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kicad-testing-small: 10.0-2026-10-07 -> 10.0-2026-11-01
Date: Mon, 19 Oct 2026 15:34:57 +0000
Message-ID: <576029.patch.2673d8bc0b13@nixpkgs.nixlore.dev>
In-Reply-To: <576029@nixpkgs.nixlore.dev>
References: <576029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576029/commits/2673d8bc0b13440aeead32cc2967652103596aa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kicad/versions.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index b8929b689972..096b80e75d59 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,23 +25,23 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-10-07";
+      version = "10.0-2026-11-01";
       src = {
-        rev = "e863081677e459686ccf8759c87755cadde34aae";
-        sha256 = "1ncijhdls5w257qr18fphlzwl6as0fdxc1h3pa75b443am9crv20";
+        rev = "c853991b7815bfe3fb78e4b5cf5686be0b318a5d";
+        sha256 = "0rxdch9ry4jphkf4v66cj52ci1bx7dr8xmdnjv20xfliwzvinf9f";
       };
     };
     libVersion = {
-      version = "10.0-2026-10-07";
+      version = "10.0-2026-11-01";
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
