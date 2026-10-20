From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vifm-full: 0.14.4 -> 0.14.5
Date: Tue, 20 Oct 2026 21:10:14 +0000
Message-ID: <576553.patch.521b69a7da6e@nixpkgs.nixlore.dev>
In-Reply-To: <576553@nixpkgs.nixlore.dev>
References: <576553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576553/commits/521b69a7da6e832e0d78b28d2ea7e2008fe3ffb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vifm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vifm/package.nix b/pkgs/by-name/vi/vifm/package.nix
index 89908a6b7e23..ce85d6015b67 100644
--- a/pkgs/by-name/vi/vifm/package.nix
+++ b/pkgs/by-name/vi/vifm/package.nix
@@ -23,11 +23,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = if isFullPackage then "vifm-full" else "vifm";
-  version = "0.14.4";
+  version = "0.14.5";
 
   src = fetchurl {
     url = "https://github.com/vifm/vifm/releases/download/v${finalAttrs.version}/vifm-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-QLwy7BDYKa2j0Cl9M81PMCxSC7QxKH1UT8CgWuRf2xs=";
+    hash = "sha256-XeM/1mN86Rzc4WI1jsOT9v5elzTesYM+oWd21hmWBCI=";
   };
 
   nativeBuildInputs = [
