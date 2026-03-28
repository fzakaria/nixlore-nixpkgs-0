From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoconf: 2.72 -> 2.73
Date: Sat, 28 Mar 2026 21:46:21 +0000
Message-ID: <504506.patch.607db486b1c5@nixpkgs.nixlore.dev>
In-Reply-To: <504506@nixpkgs.nixlore.dev>
References: <504506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504506/commits/607db486b1c54aac94b9ced0e9e9b18271de93be
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://mail.gnu.org/archive/html/autotools-announce/2026-03/msg00000.html
---
 pkgs/development/tools/misc/autoconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index 6eac0fd18393..818117f1bb12 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "autoconf";
-  version = "2.72";
+  version = "2.73";
   outputs = [
     "out"
     "doc"
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnu/autoconf/autoconf-${version}.tar.xz";
-    hash = "sha256-uohcExlXjWyU1G6bDc60AUyq/iSQ5Deg28o/JwoiP1o=";
+    hash = "sha256-n9ZyschCX6wvpn+gR3uZCYcmi5D/NtXwFtrle+DWtS4=";
   };
 
   strictDeps = true;
