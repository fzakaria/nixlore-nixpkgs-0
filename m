From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netatalk: add new sqlite CNDI backend
Date: Tue, 06 Jan 2026 14:43:58 +0000
Message-ID: <477459.patch.25eb8cfb15fb@nixpkgs.nixlore.dev>
In-Reply-To: <477459@nixpkgs.nixlore.dev>
References: <477459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477459/commits/25eb8cfb15fb36be81ef5ca158929fd97169bbd4
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netatalk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
index e5f418735096..92a206755b81 100644
--- a/pkgs/by-name/ne/netatalk/package.nix
+++ b/pkgs/by-name/ne/netatalk/package.nix
@@ -25,6 +25,7 @@
   dbus,
   iniparser,
   pandoc,
+  sqlite,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -62,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     iniparser
     pandoc
+    sqlite
   ];
 
   mesonFlags = [
