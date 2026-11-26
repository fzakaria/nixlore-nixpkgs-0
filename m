From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dns-over-https: 2.3.10 -> 2.4.0
Date: Thu, 26 Nov 2026 18:30:24 +0000
Message-ID: <593755.patch.c5731c6fcf65@nixpkgs.nixlore.dev>
In-Reply-To: <593755@nixpkgs.nixlore.dev>
References: <593755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593755/commits/c5731c6fcf6522e8a46dea42252e5114690d8ec7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dns-over-https/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dns-over-https/package.nix b/pkgs/by-name/dn/dns-over-https/package.nix
index 9182e664b9de..bb67a3b28b8a 100644
--- a/pkgs/by-name/dn/dns-over-https/package.nix
+++ b/pkgs/by-name/dn/dns-over-https/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "dns-over-https";
-  version = "2.3.10";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "m13253";
     repo = "dns-over-https";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQ6OyZfQMtW9nZcvlBjHk0R96NQr0Lc2mGB5taC0d6k=";
+    hash = "sha256-Nmk3exLzWNRdyEt/Bx4qxoToLwf4X6YABSGEWsCpsu8=";
   };
 
-  vendorHash = "sha256-46BrN50G5IhdMwMVMU9Wdj/RFzUzIPoTRucCedMGu4g=";
+  vendorHash = "sha256-5BFU3EBcFwyiLe6Wq49BDS/CFshLXIruAiDMWCa4sn0=";
 
   ldflags = [
     "-w"
