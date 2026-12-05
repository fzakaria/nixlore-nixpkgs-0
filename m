From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haproxy: 3.4.9 -> 3.5.0
Date: Sat, 05 Dec 2026 15:06:54 +0000
Message-ID: <597962.patch.6e0bacfa13ba@nixpkgs.nixlore.dev>
In-Reply-To: <597962@nixpkgs.nixlore.dev>
References: <597962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597962/commits/6e0bacfa13ba7279e7ed1dd41b1019a0c665b525
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.haproxy.org/download/3.5/src/CHANGELOG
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
