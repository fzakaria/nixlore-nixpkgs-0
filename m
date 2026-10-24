From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-mqtt-forwarder: 4.6.1 -> 4.7.0-test.2
Date: Sat, 24 Oct 2026 15:16:24 +0000
Message-ID: <578351.patch.c116144b26a6@nixpkgs.nixlore.dev>
In-Reply-To: <578351@nixpkgs.nixlore.dev>
References: <578351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578351/commits/c116144b26a6f085b8a821406cb2c7d476c1b104
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
index 020d80780142..0ce4eb756834 100644
--- a/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
+++ b/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "chirpstack-mqtt-forwarder";
-  version = "4.6.1";
+  version = "4.7.0-test.2";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-mqtt-forwarder";
     rev = "v${version}";
-    hash = "sha256-xt94DxiDkyS0o9sSV6ye1vRi08ey4rmh1acpNI38fUE=";
+    hash = "sha256-GOeyJdswMcyhuhvZdwBWtnp0mjr/dzLhgXSq6CVklwA=";
   };
 
-  cargoHash = "sha256-qGN6AhPV6EOEo5xdwlHCENUmKzWhquOXCvXP7X0Y2WE=";
+  cargoHash = "sha256-wUyzT2Ub6CRngb0qycC2s0Rafor6n1/jj5PSmBXFL/U=";
 
   nativeBuildInputs = [ protobuf ];
 
