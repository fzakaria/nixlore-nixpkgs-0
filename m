From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openthread-border-router: build with nixpkgs cjson
Date: Sun, 07 Jun 2026 08:22:54 +0000
Message-ID: <529064.patch.4c2690d51ff4@nixpkgs.nixlore.dev>
In-Reply-To: <529064@nixpkgs.nixlore.dev>
References: <529064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529064/commits/4c2690d51ff42d89fa41f57da6e1591fa9ca0946
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream added an option for using a system provided copy of cjson.
---
 pkgs/by-name/op/openthread-border-router/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index edd4d40fd262..7a6a1fa571d5 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -10,6 +10,7 @@
   jsoncpp,
   boost,
   nodejs,
+  cjson,
   bashNonInteractive,
   buildNpmPackage,
 }:
@@ -61,6 +62,7 @@ stdenv.mkDerivation {
     jsoncpp
     boost
     dbus
+    cjson
     (lib.getBin bashNonInteractive)
   ];
 
