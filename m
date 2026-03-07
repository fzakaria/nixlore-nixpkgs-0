From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.uefi-firmware-parser: 1.12 -> 1.13
Date: Sat, 07 Mar 2026 10:03:17 +0000
Message-ID: <497508.patch.e000ccaf9b2d@nixpkgs.nixlore.dev>
In-Reply-To: <497508@nixpkgs.nixlore.dev>
References: <497508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497508/commits/e000ccaf9b2dd7f19ad55c12c6fa0e7fe20b43bc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/uefi-firmware-parser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uefi-firmware-parser/default.nix b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
index a1f32de22bb8..4fb57e447036 100644
--- a/pkgs/development/python-modules/uefi-firmware-parser/default.nix
+++ b/pkgs/development/python-modules/uefi-firmware-parser/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "uefi-firmware-parser";
-  version = "1.12";
+  version = "1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
