From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kicad-testing{,-small}: 10.0-2026-08-14 -> 10.0-2026-10-07
Date: Thu, 08 Oct 2026 00:41:22 +0000
Message-ID: <571559.patch.79e04668583f@nixpkgs.nixlore.dev>
In-Reply-To: <571559@nixpkgs.nixlore.dev>
References: <571559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571559/commits/79e04668583f8616648f080a6d1ab5a704dfa144
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kicad/code/kicad/-/compare/29b1e0f34f2fefcaebe6f53103390e6a79f0646f...e863081677e459686ccf8759c87755cadde34aae
---
 pkgs/by-name/ki/kicad/versions.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index 837d4987109e..e4b50ba81036 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,23 +25,23 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-08-14";
+      version = "10.0-2026-10-07";
       src = {
-        rev = "29b1e0f34f2fefcaebe6f53103390e6a79f0646f";
-        sha256 = "12hnm0kwxf1m6z0xflh75swkfbwvykkasmv3a2n0bhqgl9snafbp";
+        rev = "e863081677e459686ccf8759c87755cadde34aae";
+        sha256 = "1ncijhdls5w257qr18fphlzwl6as0fdxc1h3pa75b443am9crv20";
       };
     };
     libVersion = {
-      version = "10.0-2026-08-14";
+      version = "10.0-2026-10-07";
       libSources = {
-        symbols.rev = "94d8f4635e3ce67695aae0ee16d983d32346feaf";
-        symbols.sha256 = "12w7qbqm9wk6b7d8ljdd46afskkqc2aanh8fyf36frwqy1mjfx87";
-        templates.rev = "cafa8b3ef4735f830212299da26629e9bcd62c02";
+        symbols.rev = "1b2b42d49bc41559e43f590b084e7fe8f1e7f5fc";
+        symbols.sha256 = "056m402jkzz3pl5h2k48ywcqcrivvnhwrpc1rrxblcsmk1psfsxb";
+        templates.rev = "4648afc6db95e2d4f1fef21274ccf82235cedf1f";
         templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";
-        footprints.rev = "a2d01395d25f14158f2ca0b17adcc8fcb45fe443";
-        footprints.sha256 = "0jr9q1yrlxbb796wrsrnlplb2a05k3z0g1m1dn3c87cf9ffmlaz0";
-        packages3d.rev = "67538dca1b8583dec9bd2a45d4eeced6fa287923";
-        packages3d.sha256 = "1gqqi91g1yynfgmxl5l34g1rg3gjksl54xd1zsgp4kvyi5w50b3r";
+        footprints.rev = "25a0b01dd7d0f130582e535f368f64a90ecd3f1a";
+        footprints.sha256 = "06qc8nkgfd5301bzqqiqwg44g6pgjn0i9gp8j4585ay1vfd19ab4";
+        packages3d.rev = "dd37eac8d2f52389c61120439c04a6617f11aff5";
+        packages3d.sha256 = "1q9jdrqcbxypy5zw50ganhkri71pq796ghxx3b10pin0300d1lwl";
       };
     };
   };
