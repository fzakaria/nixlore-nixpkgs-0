From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libeduvpn-common: 3.0.0 -> 4.0.0
Date: Sat, 08 Nov 2025 12:37:28 +0000
Message-ID: <459737.patch.a6252d433760@nixpkgs.nixlore.dev>
In-Reply-To: <459737@nixpkgs.nixlore.dev>
References: <459737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459737/commits/a6252d4337601c98515e526513558a20fb1130fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libeduvpn-common/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
index e38f20f5f825..96e338fa95d2 100644
--- a/pkgs/by-name/li/libeduvpn-common/package.nix
+++ b/pkgs/by-name/li/libeduvpn-common/package.nix
@@ -6,11 +6,11 @@
 
 buildGoModule rec {
   pname = "libeduvpn-common";
-  version = "3.0.0";
+  version = "4.0.0";
 
   src = fetchurl {
     url = "https://codeberg.org/eduVPN/eduvpn-common/releases/download/${version}/eduvpn-common-${version}.tar.xz";
-    hash = "sha256-aQpOoY3rDF9DeQ/8tRYdBs4s2IdwAe62y9KfXPMsb4k=";
+    hash = "sha256-pMxcHiX6Ct6QpU13JnoEyqt7bd58dmOxoncIp6PDvgo=";
   };
 
   vendorHash = null;
