From: "lylythechosenone" <code@lysandermealy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netbird-dashboard: 2.23.1 -> 2.25.0
Date: Tue, 30 Dec 2025 19:22:27 +0000
Message-ID: <475382.patch.048070e4004f@nixpkgs.nixlore.dev>
In-Reply-To: <475382@nixpkgs.nixlore.dev>
References: <475382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475382/commits/048070e4004f0872594aa733782f5bc371f02750
X-GitHub-Login: lylythechosenone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird-dashboard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird-dashboard/package.nix b/pkgs/by-name/ne/netbird-dashboard/package.nix
index 3a5a9d8478d4..cb1ba67bfd34 100644
--- a/pkgs/by-name/ne/netbird-dashboard/package.nix
+++ b/pkgs/by-name/ne/netbird-dashboard/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage rec {
   pname = "netbird-dashboard";
-  version = "2.23.1";
+  version = "2.25.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "dashboard";
     rev = "v${version}";
-    hash = "sha256-zM8vSQzhJqOgqKyRW7NSh/dX6pA+BRj+bExuQYmcWR4=";
+    hash = "sha256-P0qTxUdyM2Ect2+GSLC0vJbAxvaLXQi1ZMFujBnGKQ0=";
   };
 
   npmDepsHash = "sha256-RIhVSRjqzFawXaRZHAUwGodnNerGz+I3GbPFsP5qESY=";
