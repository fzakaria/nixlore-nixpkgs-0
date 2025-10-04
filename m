From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antimatter-dimensions: 0-unstable-2025-07-15 -> 0-unstable-2025-09-17
Date: Sat, 04 Oct 2025 20:54:59 +0000
Message-ID: <448626.patch.3f72881abfd1@nixpkgs.nixlore.dev>
In-Reply-To: <448626@nixpkgs.nixlore.dev>
References: <448626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448626/commits/3f72881abfd1209772bf379798942f39c895b59b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antimatter-dimensions/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
index 1b32d06b5b7a..7052b32ae64e 100644
--- a/pkgs/by-name/an/antimatter-dimensions/package.nix
+++ b/pkgs/by-name/an/antimatter-dimensions/package.nix
@@ -19,12 +19,12 @@ let
 in
 buildNpmPackage rec {
   pname = "antimatter-dimensions";
-  version = "0-unstable-2025-07-15";
+  version = "0-unstable-2025-09-17";
   src = fetchFromGitHub {
     owner = "IvarK";
     repo = "AntimatterDimensionsSourceCode";
-    rev = "01d29026a9d4a85193b563ab0a44b2b3cf02ad6e";
-    hash = "sha256-w66JgLo4SX0b63LjRd1XKDs7O/TpFFJYSbE+dOW1Unw=";
+    rev = "8b5a34c1211df7cb35969dc8e5d402b0b28b7589";
+    hash = "sha256-ptyLpGtHHhsPBS//LpuO327uXPqQWTs1DLGjcsrvZtw=";
   };
   nativeBuildInputs = [
     copyDesktopItems
