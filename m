From: =?utf-8?q?Micha=C5=82_Nazarewicz?= <mina86@mina86.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rxvt-unicode-plugins.tabbedex: 26.16.1 -> 26.50
Date: Mon, 30 Nov 2026 21:53:57 +0000
Message-ID: <595813.patch.3eb20cc8f079@nixpkgs.nixlore.dev>
In-Reply-To: <595813@nixpkgs.nixlore.dev>
References: <595813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595813/commits/3eb20cc8f079ca36e3bfef3ed30492eaa834aaf6
X-GitHub-Login: mina86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130215357.26BfdiSG6gLfUsexjkCvEdsbJBlYY5b4DR-GQLN-_CM@z>

Also, drop the ‘(mina86’s fork)’ note in the description.  The version
is the official version of the extension.
---
 .../rxvt-unicode-plugins/urxvt-tabbedex/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
index e60de3853d27..46d608c8bd23 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "urxvt-tabbedex";
-  version = "26.16.1";
+  version = "26.50";
 
   src = fetchFromGitHub {
     owner = "mina86";
     repo = "urxvt-tabbedex";
     rev = "v${version}";
-    hash = "sha256-e/t7AnP7nXkkazK6Oe6mw2Adf5wxR31/nFKeSaCpy/4";
+    hash = "sha256-MWrJceMJ65Q/GR1JEgt/mMlpTTtZD0gYhbMZjEdpymc=";
   };
 
   nativeBuildInputs = [ perl ];
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   installFlags = [ "PREFIX=$(out)" ];
 
   meta = {
-    description = "Tabbed plugin for rxvt-unicode with many enhancements (mina86's fork)";
+    description = "Tabbed plugin for rxvt-unicode with many enhancements";
     homepage = "https://github.com/mina86/urxvt-tabbedex";
     maintainers = [ ];
     platforms = with lib.platforms; unix;
