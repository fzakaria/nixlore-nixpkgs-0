From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.55.1 -> 2.56.0
Date: Thu, 20 Nov 2025 04:29:18 +0000
Message-ID: <463371.patch.c583d09b3722@nixpkgs.nixlore.dev>
In-Reply-To: <463371@nixpkgs.nixlore.dev>
References: <463371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463371/commits/c583d09b37220dda784a3af639aec288be5df730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
index ce550d03c3f9..d25e7a0da434 100644
--- a/pkgs/by-name/cr/crc/package.nix
+++ b/pkgs/by-name/cr/crc/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  openShiftVersion = "4.19.13";
-  okdVersion = "4.19.0-okd-scos.15";
-  microshiftVersion = "4.19.7";
+  openShiftVersion = "4.20.1";
+  okdVersion = "4.20.0-okd-scos.7";
+  microshiftVersion = "4.20.0";
   writeKey = "$(MODULEPATH)/pkg/crc/segment.WriteKey=cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitCommit = "6252bcd46a133d830ea8e3d76ab0b5a3abfe104d";
-  gitHash = "sha256-bVQKKIO+aFNwcZ84Ui1SuexsilAa/Ee/zuoHqOsK6+Y=";
+  gitCommit = "cb4c9175d15c1fae26734da75806f8d436b6799a";
+  gitHash = "sha256-QdsknUcc9ugpwiyJerxUuf70vtLMXhc3Pz+f2+sPceI=";
 in
 buildGoModule (finalAttrs: {
   pname = "crc";
-  version = "2.55.1";
+  version = "2.56.0";
 
   src = fetchFromGitHub {
     owner = "crc-org";
