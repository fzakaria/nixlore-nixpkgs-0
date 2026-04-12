From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] log4cxx: 1.6.0 -> 1.6.1
Date: Sun, 12 Apr 2026 19:57:17 +0000
Message-ID: <509357.patch.fcd575321f12@nixpkgs.nixlore.dev>
In-Reply-To: <509357@nixpkgs.nixlore.dev>
References: <509357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509357/commits/fcd575321f12daddee5d5f61cb4bf50eef1ab6ff
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17cdf9c99be2b2b41d488f4e026db480eb596d94)
---
 pkgs/by-name/lo/log4cxx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/log4cxx/package.nix b/pkgs/by-name/lo/log4cxx/package.nix
index b9cca68a18f4..c124850eaa9b 100644
--- a/pkgs/by-name/lo/log4cxx/package.nix
+++ b/pkgs/by-name/lo/log4cxx/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "log4cxx";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchurl {
-    url = "mirror://apache/logging/log4cxx/${version}/apache-${pname}-${version}.tar.gz";
-    hash = "sha256-R9doxXZcVyHPJ9Ug+H7ycikboPTg0yHHJzXVrshwGKc=";
+    url = "mirror://apache/logging/log4cxx/${version}/apache-log4cxx-${version}.tar.gz";
+    hash = "sha256-GHyFg29bLyf7Ho13x/Hyk5cl8fZJi3QrDdVpujCWX9I=";
   };
 
   postPatch = ''
