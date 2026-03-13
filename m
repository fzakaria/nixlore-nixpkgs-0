From: "Tomas Xavier Santos" <tom.xaviersantos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] appium: enable structured attrs
Date: Fri, 13 Mar 2026 05:17:11 +0000
Message-ID: <499472.patch.296c69159dbc@nixpkgs.nixlore.dev>
In-Reply-To: <499472@nixpkgs.nixlore.dev>
References: <499472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499472/commits/296c69159dbc4b585508c150c6cb1a5386641526
X-GitHub-Login: tom-xs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appium/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/appium/package.nix b/pkgs/by-name/ap/appium/package.nix
index 30e257ecdf29..fdda34953088 100644
--- a/pkgs/by-name/ap/appium/package.nix
+++ b/pkgs/by-name/ap/appium/package.nix
@@ -8,6 +8,7 @@
 buildNpmPackage rec {
   pname = "appium";
   version = "3.3.0";
+  __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://registry.npmjs.org/appium/-/appium-${version}.tgz";
