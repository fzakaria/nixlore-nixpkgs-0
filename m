From: "Phil Wetzel" <phil@audido.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mwprocapture: 1.3.0.4418 -> 1.3.0.4458
Date: Fri, 09 Oct 2026 14:38:54 +0000
Message-ID: <572148.patch.7f64ed333f71@nixpkgs.nixlore.dev>
In-Reply-To: <572148@nixpkgs.nixlore.dev>
References: <572148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572148/commits/7f64ed333f71beb7d0f9ae5b9f191e8d3b01aa00
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/mwprocapture/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/mwprocapture/default.nix b/pkgs/os-specific/linux/mwprocapture/default.nix
index 9dfc04ede158..0fa8c3bc1648 100644
--- a/pkgs/os-specific/linux/mwprocapture/default.nix
+++ b/pkgs/os-specific/linux/mwprocapture/default.nix
@@ -18,12 +18,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "mwprocapture";
-  subVersion = "1.3.4418";
+  subVersion = "1.3.4458";
   version = "${subVersion}-${kernel.version}";
 
   src = fetchurl {
     url = "https://www.magewell.com/files/drivers/ProCaptureForLinux_${subVersion}.tar.gz";
-    sha256 = "sha256-ZUqJkARhaMo9aZOtUMEdiHEbEq10lJO6MkGjEDnfx1g=";
+    sha256 = "sha256-qdE4+ziaf8BZnJxoEQKYS2PFaCXcjv9923ayB/bDm3w=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -71,6 +71,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfreeRedistributable;
     maintainers = with lib.maintainers; [ flexiondotorg ];
     platforms = lib.platforms.linux;
-    broken = lib.versionAtLeast kernel.version "6.15";
   };
 }
