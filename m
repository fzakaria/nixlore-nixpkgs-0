From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] workstyle: 0-unstable-2023-04-15 -> 0-unstable-2025-10-19
Date: Thu, 24 Sep 2026 16:35:18 +0000
Message-ID: <566571.patch.1c89ecf6b426@nixpkgs.nixlore.dev>
In-Reply-To: <566571@nixpkgs.nixlore.dev>
References: <566571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566571/commits/1c89ecf6b4261b5b6f671d2b6d4a9302b45861b4
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workstyle/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wo/workstyle/package.nix b/pkgs/by-name/wo/workstyle/package.nix
index 7829764c9518..1f67150eb1b8 100644
--- a/pkgs/by-name/wo/workstyle/package.nix
+++ b/pkgs/by-name/wo/workstyle/package.nix
@@ -6,18 +6,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "workstyle";
-  version = "0-unstable-2023-04-15";
+  version = "0-unstable-2025-10-19";
 
   src = fetchFromGitHub {
     owner = "pierrechevalier83";
     repo = "workstyle";
-    rev = "8bde72d9a9dd67e0fc7c0545faca53df23ed3753";
-    hash = "sha256-yhnt7edhgVy/cZ6FpF6AZWPoeMeEKTXP+87no2KeIYU=";
+    rev = "dae15018c84c4f0feaf498d3676271ca0e3bec44";
+    hash = "sha256-YcAn2oIVegAHa/mpqryRR1OIIAoJvCv+IiHB7s5mZOY=";
   };
 
-  cargoHash = "sha256-es8kS1w71TuQ1pKb4/wXtpukWEBqUJUA+GX3uXOYbtU=";
-
-  doCheck = false; # No tests
+  cargoHash = "sha256-ZGOjfWqPATvDU81BYXX+KF6uTD8hjKCOVLIHn/Kd3Ks=";
 
   meta = {
     description = "Sway workspaces with style";
