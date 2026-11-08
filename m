From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vdrPlugins.markad: 4.2.22 -> 4.3.2
Date: Sun, 08 Nov 2026 21:47:21 +0000
Message-ID: <585136.patch.d000413098cc@nixpkgs.nixlore.dev>
In-Reply-To: <585136@nixpkgs.nixlore.dev>
References: <585136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585136/commits/d000413098cc58002d2f298a3d6199e87583cc80
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdr/markad/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vd/vdr/markad/default.nix b/pkgs/by-name/vd/vdr/markad/default.nix
index 81d5c599957b..8c654078546b 100644
--- a/pkgs/by-name/vd/vdr/markad/default.nix
+++ b/pkgs/by-name/vd/vdr/markad/default.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "vdr-markad";
-  version = "4.2.22";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     repo = "vdr-plugin-markad";
     owner = "kfb77";
-    hash = "sha256-Sp9saT/w3QwLEz9mo4kMUrXMXc5S/DOxm4nN1FPEgtk=";
+    hash = "sha256-mqKgOLjkJAWSMCrnvlJBPECozPwqWyG04BPWWWewsSM=";
     tag = "V${version}";
   };
 
