From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb2-cli: 2.7.5 -> 2.8.0
Date: Fri, 24 Apr 2026 12:50:04 +0000
Message-ID: <513070.patch.5ec953c4b743@nixpkgs.nixlore.dev>
In-Reply-To: <513070@nixpkgs.nixlore.dev>
References: <513070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513070/commits/5ec953c4b74351df098e107dc998cc4646cd4c0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb2-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/influxdb2-cli/package.nix b/pkgs/by-name/in/influxdb2-cli/package.nix
index c7833547a8a3..4cd697ab2f86 100644
--- a/pkgs/by-name/in/influxdb2-cli/package.nix
+++ b/pkgs/by-name/in/influxdb2-cli/package.nix
@@ -7,13 +7,13 @@
 }:
 
 let
-  version = "2.7.5";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "influxdata";
     repo = "influx-cli";
     rev = "v${version}";
-    sha256 = "sha256-0Gyoy9T5pA+40k8kKybWBMtOfpKZxw3Vvp4ZB4ptcJs=";
+    sha256 = "sha256-3DCvWaiGLw9OSs/b9za1jgrPDo2Txw5b5h46ElTMEks=";
   };
 
 in
@@ -24,7 +24,7 @@ buildGoModule {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-Ov0TPoMm0qi7kkWUUni677sCP1LwkT9+n3KHcAlQkDA=";
+  vendorHash = "sha256-NsOkQwMH/AANUBReXmGR0fFQAtosA9iSla5JXyhrPYE=";
   subPackages = [ "cmd/influx" ];
 
   ldflags = [
