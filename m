From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeduvpn-common: 4.0.0 -> 5.0.3
Date: Thu, 19 Mar 2026 12:51:02 +0000
Message-ID: <501298.patch.fe946724559d@nixpkgs.nixlore.dev>
In-Reply-To: <501298@nixpkgs.nixlore.dev>
References: <501298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501298/commits/fe946724559dc30055efd6773e69177a62766089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeduvpn-common/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
index c3620c01b38d..a7e677cb9ee9 100644
--- a/pkgs/by-name/li/libeduvpn-common/package.nix
+++ b/pkgs/by-name/li/libeduvpn-common/package.nix
@@ -6,11 +6,11 @@
 
 buildGoModule (finalAttrs: {
   pname = "libeduvpn-common";
-  version = "4.0.0";
+  version = "5.0.3";
 
   src = fetchurl {
     url = "https://codeberg.org/eduVPN/eduvpn-common/releases/download/${finalAttrs.version}/eduvpn-common-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pMxcHiX6Ct6QpU13JnoEyqt7bd58dmOxoncIp6PDvgo=";
+    hash = "sha256-mD0LWhYVCzNMFPXQeOgV5go+rRJh4W0o48AFaJKlCcU=";
   };
 
   vendorHash = null;
