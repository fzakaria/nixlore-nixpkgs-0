From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libguestfs-appliance: 1.56.0 -> 1.58.1
Date: Thu, 22 Oct 2026 15:52:02 +0000
Message-ID: <577433.patch.4de8661a35c1@nixpkgs.nixlore.dev>
In-Reply-To: <577433@nixpkgs.nixlore.dev>
References: <577433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577433/commits/4de8661a35c187b0ab3499ecc69cd483da263c37
X-GitHub-Login: r-ryantm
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
