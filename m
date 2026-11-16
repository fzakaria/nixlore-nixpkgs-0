From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.64.0 -> 2.65.0
Date: Mon, 16 Nov 2026 08:19:27 +0000
Message-ID: <588925.patch.3d9e739e1aa6@nixpkgs.nixlore.dev>
In-Reply-To: <588925@nixpkgs.nixlore.dev>
References: <588925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588925/commits/3d9e739e1aa6cb56263984fa2090f3003192f731
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
index 07e1b6880105..a73de4213671 100644
--- a/pkgs/by-name/cr/crc/package.nix
+++ b/pkgs/by-name/cr/crc/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  openShiftVersion = "4.22.14";
-  okdVersion = "4.22.0-okd-scos.10";
-  microshiftVersion = "4.22.13";
+  openShiftVersion = "5.0.0";
+  okdVersion = "5.0.0-okd-scos.4";
+  microshiftVersion = "5.0.0";
   writeKey = "$(MODULEPATH)/pkg/crc/segment.WriteKey=cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitCommit = "4580927327065845e871d77765a92a17500629b7";
-  gitHash = "sha256-8FT6vGVpuestM9OmeGDQvi1mBBsIN0IyV0WFmtK1z/w=";
+  gitCommit = "e202c0797c193684293a0ac74dcd5d13d712bf4d";
+  gitHash = "sha256-uYyiiCi6IapTqAJS/KB3BuIsO+m0FfkSQt0KUSPpK6I=";
 in
 buildGoModule (finalAttrs: {
   pname = "crc";
-  version = "2.64.0";
+  version = "2.65.0";
 
   src = fetchFromGitHub {
     owner = "crc-org";
