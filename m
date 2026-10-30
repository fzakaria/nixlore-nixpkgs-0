From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kicad-testing{,-small}: 10.0-2026-11-01 -> 10.0-2026-11-02
Date: Fri, 30 Oct 2026 05:17:56 +0000
Message-ID: <580809.patch.48f24bd22fe6@nixpkgs.nixlore.dev>
In-Reply-To: <580809@nixpkgs.nixlore.dev>
References: <580809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580809/commits/48f24bd22fe679d5dfc9da4124425c383e7b6996
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/kicad/code/kicad/-/compare/c853991b7815bfe3fb78e4b5cf5686be0b318a5d...393c65ff26e7aecc472fbc62b811ed71e17f06a2

Signed-off-by: Ryan Omasta <git@ryand.ca>
---
 pkgs/by-name/ki/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
index d72cc6198804..4acb1dd2c5cf 100644
--- a/pkgs/by-name/ki/kicad/versions.nix
+++ b/pkgs/by-name/ki/kicad/versions.nix
@@ -25,14 +25,14 @@
   };
   "kicad-testing" = {
     kicadVersion = {
-      version = "10.0-2026-11-01";
+      version = "10.0-2026-11-02";
       src = {
-        rev = "c853991b7815bfe3fb78e4b5cf5686be0b318a5d";
-        sha256 = "0rxdch9ry4jphkf4v66cj52ci1bx7dr8xmdnjv20xfliwzvinf9f";
+        rev = "393c65ff26e7aecc472fbc62b811ed71e17f06a2";
+        sha256 = "0ngsqrwvhriw2xnxnirix2igmaqgs833drjrd3l89ha8ngdah1j6";
       };
     };
     libVersion = {
-      version = "10.0-2026-11-01";
+      version = "10.0-2026-11-02";
       libSources = {
         symbols.rev = "402e704beb3ed5d6d15f689d31a3273fdce7240f";
         symbols.sha256 = "043jj2wadj5w9f0w9rh3fr2c36cf5alb4qyd16x8gr9h87v7grg1";
