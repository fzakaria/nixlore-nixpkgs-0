From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.63.0 -> 2.64.0
Date: Wed, 30 Sep 2026 11:09:50 +0000
Message-ID: <568596.patch.08952ae110c0@nixpkgs.nixlore.dev>
In-Reply-To: <568596@nixpkgs.nixlore.dev>
References: <568596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568596/commits/08952ae110c07b6f2ffdedb92eb83103f3bd29f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
index 38d1c5dd482c..07e1b6880105 100644
--- a/pkgs/by-name/cr/crc/package.nix
+++ b/pkgs/by-name/cr/crc/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  openShiftVersion = "4.22.7";
-  okdVersion = "4.22.0-okd-scos.6";
-  microshiftVersion = "4.22.0";
+  openShiftVersion = "4.22.14";
+  okdVersion = "4.22.0-okd-scos.10";
+  microshiftVersion = "4.22.13";
   writeKey = "$(MODULEPATH)/pkg/crc/segment.WriteKey=cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitCommit = "3a67a3687c5e9013e09a316991f92ef419841481";
-  gitHash = "sha256-gLDRnt0yVUe4OJU+LVpFA+7U0VnlXkmkcQVcB72ULqQ=";
+  gitCommit = "4580927327065845e871d77765a92a17500629b7";
+  gitHash = "sha256-8FT6vGVpuestM9OmeGDQvi1mBBsIN0IyV0WFmtK1z/w=";
 in
 buildGoModule (finalAttrs: {
   pname = "crc";
-  version = "2.63.0";
+  version = "2.64.0";
 
   src = fetchFromGitHub {
     owner = "crc-org";
