From: "Wild Sands" <152220115+wildsands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-bin: 26.09.3 -> 26.09.4
Date: Mon, 09 Nov 2026 21:06:54 +0000
Message-ID: <585691.patch.e33f8ed7b910@nixpkgs.nixlore.dev>
In-Reply-To: <585691@nixpkgs.nixlore.dev>
References: <585691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585691/commits/e33f8ed7b91028554d6cb94f41864940e45fd792
X-GitHub-Login: wildsands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ankitects/anki/releases/tag/26.09.4
---
 pkgs/by-name/an/anki-bin/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
index f2c47be4d6b9..1b8caf6849ee 100644
--- a/pkgs/by-name/an/anki-bin/package.nix
+++ b/pkgs/by-name/an/anki-bin/package.nix
@@ -15,26 +15,26 @@
 let
   pname = "anki-bin";
   # Update hashes for both Linux and Darwin!
-  version = "26.09.3";
+  version = "26.09.4";
 
   sources = {
     linux-aarch64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-linux-aarch64.tar.zst";
-      hash = "sha256-C1hu/bDjWCvuO50IufpX32gfuXqAZtdqZ0PhvD/DMes=";
+      hash = "sha256-lWyI2MIk3nV9kPvgiAqSuC0JZ31AAlvCXxkMHoxn51s=";
     };
     linux-x86_64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-linux-x86_64.tar.zst";
-      hash = "sha256-1w4Blxp6oZCxiZJ1c+5kPyUl/4QOr67Meo+M3lBWULM=";
+      hash = "sha256-H0pr3/z7/HXcXvYyqg5EuHvfdhVnnUC+i7jbRO/Abpo=";
     };
 
     # For some reason anki distributes completely separate dmg-files for the aarch64 version and the x86_64 version
     darwin-x86_64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-mac-intel.dmg";
-      hash = "sha256-exI+/sqxOV0D/fTl303xbvxyyWKcOLUO+MrWktMQvXc=";
+      hash = "sha256-ox1nPDmFHw9us/pT8lcM0GGCtALUFODVcW+ri5YpYVk=";
     };
     darwin-aarch64 = fetchurl {
       url = "https://github.com/ankitects/anki/releases/download/${version}/anki-${version}-mac-apple.dmg";
-      hash = "sha256-s2/o9sAVpgL+rz7zj1lnwnyJZO4wpcdMolMiJc9gI0U=";
+      hash = "sha256-UnuWi4jVTLAwjR3noe4ZMQmGNUbhy2Lc0Ba9k72BZoQ=";
     };
   };
 
