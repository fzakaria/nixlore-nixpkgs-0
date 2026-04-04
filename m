From: "lukts30" <llukas21307@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] libguestfs-appliance: 1.56.0 -> 1.58.1
Date: Sat, 04 Apr 2026 07:29:33 +0000
Message-ID: <506530.patch.2dac70302fbf@nixpkgs.nixlore.dev>
In-Reply-To: <506530@nixpkgs.nixlore.dev>
References: <506530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506530/commits/2dac70302fbf0ed907a267df14bbae853b5c019d
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libguestfs-appliance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs-appliance/package.nix b/pkgs/by-name/li/libguestfs-appliance/package.nix
index c6e6274dbd8c..671e5caad530 100644
--- a/pkgs/by-name/li/libguestfs-appliance/package.nix
+++ b/pkgs/by-name/li/libguestfs-appliance/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "libguestfs-appliance";
-  version = "1.56.0";
+  version = "1.58.1";
 
   src = fetchurl {
     url = "https://download.libguestfs.org/binaries/appliance/appliance-${version}.tar.xz";
-    hash = "sha256-YbJlNaogMyutdtc7d+etyJvdd//yE8tedsZfkGXJr54=";
+    hash = "sha256-Z3nOP8ggoowWB3KYkuU6G6QYvkSA9S4EV7s4HqtAinI=";
   };
 
   installPhase = ''
