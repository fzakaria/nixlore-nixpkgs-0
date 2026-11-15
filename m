From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freifunk-meshviewer: 13.2.0 -> 14.0.0
Date: Sun, 15 Nov 2026 14:46:15 +0000
Message-ID: <588616.patch.4dff056e9f02@nixpkgs.nixlore.dev>
In-Reply-To: <588616@nixpkgs.nixlore.dev>
References: <588616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588616/commits/4dff056e9f02f294a3217512915a4409ccb0d684
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freifunk-meshviewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/freifunk-meshviewer/package.nix b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
index 712ea00afd05..dc67cbc9dcd1 100644
--- a/pkgs/by-name/fr/freifunk-meshviewer/package.nix
+++ b/pkgs/by-name/fr/freifunk-meshviewer/package.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "freifunk-meshviewer";
 
-  version = "13.2.0";
+  version = "14.0.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "freifunk";
     repo = "meshviewer";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-ni5Ln9K+Bqq88oi+nwOyCqibJz3TesVreHDWEec6Xzk=";
+    sha256 = "sha256-J1QvXF39H3oiJwmKYqQq/QoRq3ZUI9AlfaRkehmnxEU=";
   };
 
-  npmDepsHash = "sha256-gdGaJSwT5EYcrL/VBId4c6VFmyEbQ9v2LEJP1jc8yO8=";
+  npmDepsHash = "sha256-qlOWxAgcOMKhc4FcBdvtxmadMtaDwnjQgYRnnIwYM00=";
 
   installPhase = ''
     mkdir -p $out/share/freifunk-meshviewer/
