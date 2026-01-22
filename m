From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debos: 1.1.5 -> 1.1.7
Date: Thu, 22 Jan 2026 15:07:35 +0000
Message-ID: <482709.patch.03d37494d205@nixpkgs.nixlore.dev>
In-Reply-To: <482709@nixpkgs.nixlore.dev>
References: <482709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482709/commits/03d37494d205b5da2a9502c83fbf8a7b13f45bf1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/debos/package.nix b/pkgs/by-name/de/debos/package.nix
index 5a5c2f0e6f6f..5e3922caaac6 100644
--- a/pkgs/by-name/de/debos/package.nix
+++ b/pkgs/by-name/de/debos/package.nix
@@ -13,16 +13,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "debos";
-  version = "1.1.5";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "go-debos";
     repo = "debos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Xv7r1uyISp1whALtFZWNQgTMH0swd/0+QdRCmXM4DQ=";
+    hash = "sha256-Bu0rLrRp1oeWSMm78DhNM6MsBeG+vAkoRbbqKTThD/8=";
   };
 
-  vendorHash = "sha256-FdcmitxGKzkHqFjllDGW24Lr8yrsYDBzuEDRco9CW14=";
+  vendorHash = "sha256-+3PAqCOFtR8HC4uNNxH1cKk/qkD13zuydTsZte1mQ+c=";
 
   nativeBuildInputs = [
     dpkg
