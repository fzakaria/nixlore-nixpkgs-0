From: "skelettor" <skelettor@skcloud.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: 0.8.4 -> 0.8.8
Date: Sun, 21 Jun 2026 07:58:27 +0000
Message-ID: <533852.patch.155945a61e6f@nixpkgs.nixlore.dev>
In-Reply-To: <533852@nixpkgs.nixlore.dev>
References: <533852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533852/commits/155945a61e6f120726286edc71174e6b609a0b17
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1152a503044067297b5d65f08d0d65ee703b20ed)
---
 pkgs/by-name/op/openlinkhub/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index be17e1b1a847..7d15eadd40a4 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "openlinkhub";
-  version = "0.8.4";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "jurkovic-nikola";
     repo = "OpenLinkHub";
     tag = finalAttrs.version;
-    hash = "sha256-yxLRwYsBvwpPVeQWx8R9bfbtdkGu2qUsDiyoijcTD2g=";
+    hash = "sha256-uYuhmvdHNVs19egakwDOvIJ2IEAeZEAV6qgMYEl+Ie4=";
   };
 
   proxyVendor = true;
