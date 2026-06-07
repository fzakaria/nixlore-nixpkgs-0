From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openthread-border-router: remove boost
Date: Sun, 07 Jun 2026 08:22:55 +0000
Message-ID: <529064.patch.bbaa619208a4@nixpkgs.nixlore.dev>
In-Reply-To: <529064@nixpkgs.nixlore.dev>
References: <529064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529064/commits/bbaa619208a42af7785f6441efcc8bd03d5dca03
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is no longer using boost.
---
 pkgs/by-name/op/openthread-border-router/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
index 7a6a1fa571d5..5f968dc5d0c8 100644
--- a/pkgs/by-name/op/openthread-border-router/package.nix
+++ b/pkgs/by-name/op/openthread-border-router/package.nix
@@ -8,7 +8,6 @@
   dbus,
   protobuf,
   jsoncpp,
-  boost,
   nodejs,
   cjson,
   bashNonInteractive,
@@ -60,7 +59,6 @@ stdenv.mkDerivation {
     systemdLibs
     protobuf
     jsoncpp
-    boost
     dbus
     cjson
     (lib.getBin bashNonInteractive)
