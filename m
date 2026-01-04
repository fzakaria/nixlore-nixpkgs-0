From: "Tyler Kaminski" <durcor@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon-buggy: 1.1.0
Date: Sun, 04 Jan 2026 20:33:00 +0000
Message-ID: <476940.patch.8006af85aebd@nixpkgs.nixlore.dev>
In-Reply-To: <476940@nixpkgs.nixlore.dev>
References: <476940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476940/commits/8006af85aebda791572b67d1a8ce9b7b3403cd38
X-GitHub-Login: durcor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon-buggy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/moon-buggy/package.nix b/pkgs/by-name/mo/moon-buggy/package.nix
index 96642b26bc12..de7e810e1981 100644
--- a/pkgs/by-name/mo/moon-buggy/package.nix
+++ b/pkgs/by-name/mo/moon-buggy/package.nix
@@ -6,15 +6,15 @@
 }:
 stdenv.mkDerivation rec {
   pname = "moon-buggy";
-  version = "1.0.51";
+  version = "1.1.0";
 
   buildInputs = [
     ncurses
   ];
 
   src = fetchurl {
-    url = "http://m.seehuhn.de/programs/moon-buggy-${version}.tar.gz";
-    sha256 = "0gyjwlpx0sd728dwwi7pwks4zfdy9rm1w1xbhwg6zip4r9nc2b9m";
+    url = "http://www.seehuhn.de/programs/moon-buggy/moon-buggy-${version}.tar.gz";
+    sha256 = "sha256-JZrm57GDjEBTKvXA8gzXxhc81cVS7eQIEUBkR1vPxbY=";
   };
 
   meta = {
