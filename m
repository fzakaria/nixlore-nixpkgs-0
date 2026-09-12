From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.gala: 8.5.1 -> 8.6.1
Date: Sat, 12 Sep 2026 08:03:00 +0000
Message-ID: <562517.patch.b404acdb6c6a@nixpkgs.nixlore.dev>
In-Reply-To: <562517@nixpkgs.nixlore.dev>
References: <562517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562517/commits/b404acdb6c6a1834910cdc89fc715e6419b5b04b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/gala/compare/8.5.1...8.6.1
---
 pkgs/desktops/pantheon/desktop/gala/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
index 44af0f14e982..e66e6a4a70a9 100644
--- a/pkgs/desktops/pantheon/desktop/gala/default.nix
+++ b/pkgs/desktops/pantheon/desktop/gala/default.nix
@@ -18,6 +18,8 @@
   granite7,
   gtk3,
   gtk4,
+  ibus,
+  json-glib,
   libgee,
   libhandy,
   mutter,
@@ -28,13 +30,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gala";
-  version = "8.5.1";
+  version = "8.6.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "gala";
     tag = finalAttrs.version;
-    hash = "sha256-f+/RaKG208v84q1V9NkDci0wuGAtXwjVsF7ITDAgHCQ=";
+    hash = "sha256-q2GoJSa/ECn54UM0t8Z86bdTVea6XAflotkMoEOXK0Q=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -59,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     granite7
     gtk3 # daemon-gtk3
     gtk4
+    ibus
+    json-glib
     libgee
     libhandy
     mutter
