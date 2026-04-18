From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.switchboard-plug-about: fixup build, missing json-glib
Date: Sat, 18 Apr 2026 07:09:50 +0000
Message-ID: <511094.patch.38d1b224d760@nixpkgs.nixlore.dev>
In-Reply-To: <511094@nixpkgs.nixlore.dev>
References: <511094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511094/commits/38d1b224d760787747167bc90efc3e18ac61db7e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/326608774/nixlog/2
PR #494991 stopped propagating json-glib, so now it was missing here.
---
 pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
index e9065b919beb..d8f9cada18f5 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
@@ -7,6 +7,7 @@
   ninja,
   pkg-config,
   vala,
+  json-glib,
   libadwaita,
   libgee,
   libgtop,
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
     fwupd
     granite7
     gtk4
+    json-glib
     libadwaita
     libgee
     libgtop
