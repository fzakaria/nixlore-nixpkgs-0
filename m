From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/53] python3Packages.home-assistant-chip-wheels: fix version metadata
Date: Wed, 04 Mar 2026 01:57:04 +0000
Message-ID: <496442.patch.4c701c5b8741@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/4c701c5b87418f0881189581384ce36836041e78
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-wheels/default.nix      | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 9fe4467205ff..8ccc67b828a0 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -65,6 +65,7 @@
 stdenv.mkDerivation rec {
   pname = "home-assistant-chip-wheels";
   version = "2025.7.0";
+
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "chip-wheels";
@@ -262,7 +263,7 @@ stdenv.mkDerivation rec {
     "chip_config_memory_debug_dmalloc=false"
     ''chip_mdns="minimal"''
     ''chip_minmdns_default_policy="libnl"''
-    ''chip_python_version="${lib.versions.majorMinor python.version}"''
+    ''chip_python_version="${version}"''
     ''chip_python_platform_tag="any"''
     ''chip_python_package_prefix="home-assistant-chip"''
     ''custom_toolchain="custom"''
