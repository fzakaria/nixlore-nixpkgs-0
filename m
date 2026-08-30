From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rewritefs: 0-unstable-2021-10-03 -> 0-unstable-2026-08-24
Date: Sun, 30 Aug 2026 01:17:42 +0000
Message-ID: <557867.patch.8130dc557914@nixpkgs.nixlore.dev>
In-Reply-To: <557867@nixpkgs.nixlore.dev>
References: <557867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557867/commits/8130dc557914d403a457952251eed4a5567fa73e
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewritefs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/rewritefs/package.nix b/pkgs/by-name/re/rewritefs/package.nix
index 7818d0ab7acc..699673394afb 100644
--- a/pkgs/by-name/re/rewritefs/package.nix
+++ b/pkgs/by-name/re/rewritefs/package.nix
@@ -4,24 +4,24 @@
   fetchFromGitHub,
   pkg-config,
   fuse3,
-  pcre,
+  pcre2,
 }:
 
 stdenv.mkDerivation {
   pname = "rewritefs";
-  version = "0-unstable-2021-10-03";
+  version = "0-unstable-2026-08-24";
 
   src = fetchFromGitHub {
     owner = "sloonz";
     repo = "rewritefs";
-    rev = "3a56de8b5a2d44968b8bc3885c7d661d46367306";
-    sha256 = "1w2rik0lhqm3wr68x51zs45gqfx79l7fi4p0sqznlfq7sz5s8xxn";
+    rev = "7a4f971ed4c3e8c838c01c924340a0eed22d3b0f";
+    sha256 = "sha256-Vv9W7zQIILwxfFZmdZcUnJlMYGeHFt9WUXcliACnNoE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     fuse3
-    pcre
+    pcre2
   ];
 
   prePatch = ''
