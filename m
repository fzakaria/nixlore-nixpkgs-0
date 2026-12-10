From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: 3.4.9 -> 3.5.0
Date: Thu, 10 Dec 2026 20:05:07 +0000
Message-ID: <600476.patch.d6c3bdc8f336@nixpkgs.nixlore.dev>
In-Reply-To: <600476@nixpkgs.nixlore.dev>
References: <600476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600476/commits/d6c3bdc8f3366dfc1c7ce38eacd6a188d3ddfe92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.haproxy.org/download/3.5/src/CHANGELOG
(cherry picked from commit 6e0bacfa13ba7279e7ed1dd41b1019a0c665b525)
---
 pkgs/by-name/ha/haproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haproxy/package.nix b/pkgs/by-name/ha/haproxy/package.nix
index 83cde90e24dd..8c13af3f6250 100644
--- a/pkgs/by-name/ha/haproxy/package.nix
+++ b/pkgs/by-name/ha/haproxy/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "haproxy";
-  version = "3.4.9";
+  version = "3.5.0";
 
   src = fetchurl {
     url = "https://www.haproxy.org/download/${lib.versions.majorMinor finalAttrs.version}/src/haproxy-${finalAttrs.version}.tar.gz";
-    hash = "sha256-iWxVtgKewqhBYX6SoyejNfNqiWjn1RpH6toVlnPC8yA=";
+    hash = "sha256-CwIO85+dxOqh4nu7ZshXZmu/BWRTAVP+St9m/WKSTWw=";
   };
 
   buildInputs = [
