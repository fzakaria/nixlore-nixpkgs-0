From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pid-fan-controller: 0.1.3 -> 0.1.5
Date: Fri, 07 Aug 2026 18:47:26 +0000
Message-ID: <550273.patch.2a6a1dcf120f@nixpkgs.nixlore.dev>
In-Reply-To: <550273@nixpkgs.nixlore.dev>
References: <550273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550273/commits/2a6a1dcf120fe2f4abb085dba9dd255f344351f6
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pid-fan-controller/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pid-fan-controller/package.nix b/pkgs/by-name/pi/pid-fan-controller/package.nix
index 4c1b85750e3b..416238c2f516 100644
--- a/pkgs/by-name/pi/pid-fan-controller/package.nix
+++ b/pkgs/by-name/pi/pid-fan-controller/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 let
-  version = "0.1.3";
+  version = "0.1.5";
 in
 rustPlatform.buildRustPackage {
   pname = "pid-fan-controller";
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage {
     owner = "zimward";
     repo = "pid-fan-controller";
     tag = version;
-    hash = "sha256-BgBFX4x1gMSMla7lhkFk1n5fBC1TFK0Z5Z3mFH2oBF0=";
+    hash = "sha256-2LylkjhWYMHGG/dSkbBoKv2Dpf6yNqfvsUdmJlwqPzU=";
   };
   cargoHash = "sha256-AN7EbjKZBxb8UP0MEbJUw5Y8E/rE35MByKVmxX2ctko=";
 
@@ -24,7 +24,6 @@ rustPlatform.buildRustPackage {
   '';
   postInstall = ''
     install -Dm0644 resources/pid-fan-controller.service $out/lib/systemd/system/pid-fan-controller.service
-    install -Dm0644 resources/pid-fan-controller-sleep.service $out/lib/systemd/system/pid-fan-controller-sleep.service
   '';
 
   meta = {
