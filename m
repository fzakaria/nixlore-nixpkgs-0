From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mev-boost: 1.9 -> 1.10.1
Date: Mon, 03 Nov 2025 19:42:43 +0000
Message-ID: <458215.patch.84f8e6f2b142@nixpkgs.nixlore.dev>
In-Reply-To: <458215@nixpkgs.nixlore.dev>
References: <458215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458215/commits/84f8e6f2b1428d4d6376c8f26a9c03e0e9460d5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mev-boost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mev-boost/package.nix b/pkgs/by-name/me/mev-boost/package.nix
index f36c87d7f615..0ab558f8e0a5 100644
--- a/pkgs/by-name/me/mev-boost/package.nix
+++ b/pkgs/by-name/me/mev-boost/package.nix
@@ -6,15 +6,15 @@
 
 buildGoModule rec {
   pname = "mev-boost";
-  version = "1.9";
+  version = "1.10.1";
   src = fetchFromGitHub {
     owner = "flashbots";
     repo = "mev-boost";
     rev = "v${version}";
-    hash = "sha256-VBvbiB7M6X+bQ5xEwmJo5dptiR7PIBiFDqkg1fyU8ro=";
+    hash = "sha256-Fm/zeaFJTtevEMZPK0O1QyfF7KXKcpqS2SC3DW7dn3Y=";
   };
 
-  vendorHash = "sha256-OyRyMsINy4I04E2QvToOEY7UKh2s6NUeJJO0gJI5uS0=";
+  vendorHash = "sha256-FpkQp/PgmZ9+swQYI984j87ODbT0kpanBkHfJK86FWA=";
 
   meta = with lib; {
     description = "Ethereum block-building middleware";
