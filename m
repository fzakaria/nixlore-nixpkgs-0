From: "Maciej Zonski" <me@zonni.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.it87: unstable-2024-06-09 -> unstable-2025-12-26
Date: Sat, 08 Nov 2025 03:38:11 +0000
Message-ID: <459648.patch.051eaeb43989@nixpkgs.nixlore.dev>
In-Reply-To: <459648@nixpkgs.nixlore.dev>
References: <459648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459648/commits/051eaeb4398973210d5da7fbc34e60e132688c61
X-GitHub-Login: mzonski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/it87/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index 005399e7200f..0167ce81528c 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -8,15 +8,15 @@
 
 stdenv.mkDerivation rec {
   name = "it87-${version}-${kernel.version}";
-  version = "unstable-2024-06-09";
+  version = "unstable-2025-12-26";
 
   # Original is no longer maintained.
   # This is the same upstream as the AUR uses.
   src = fetchFromGitHub {
     owner = "frankcrawford";
     repo = "it87";
-    rev = "a82899557b4779b87d444a43caf126615e03bb4a";
-    hash = "sha256-aMMK3QoeXr6mPbo4SDXE8UuWc/oJ3lpgyK7wyEDKaEM=";
+    rev = "a9eb2495220cba861ef3df63fa15265e878293b6";
+    hash = "sha256-iWyOctK+TFhVCOw2LiV4NiNFEAqNXOpSdGY//VwO8Ko=";
   };
 
   hardeningDisable = [ "pic" ];
