From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefi-firmware-parser: 1.16 -> 1.17
Date: Sun, 15 Nov 2026 05:07:51 +0000
Message-ID: <588471.patch.629442cb18d9@nixpkgs.nixlore.dev>
In-Reply-To: <588471@nixpkgs.nixlore.dev>
References: <588471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588471/commits/629442cb18d92cfd1bd601f4045c39b2ae576738
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uefi-firmware/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uefi-firmware/default.nix b/pkgs/development/python-modules/uefi-firmware/default.nix
index 753960c80e3c..2e93332a7efb 100644
--- a/pkgs/development/python-modules/uefi-firmware/default.nix
+++ b/pkgs/development/python-modules/uefi-firmware/default.nix
@@ -11,14 +11,14 @@ buildPythonPackage (finalAttrs: {
   # The distribution is published as `uefi_firmware`; the project and its
   # binary are `uefi-firmware-parser`.
   pname = "uefi_firmware";
-  version = "1.16";
+  version = "1.17";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "theopolis";
     repo = "uefi-firmware-parser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2vYTOC7cOiQXPMhYM+hqmFyCJeXCkx6RSxgaTIZqbds=";
+    hash = "sha256-6iOJ4Si6pD6QPnfv7Q7aR+nDgHovqcZL6Wp/Dkb64Uo=";
   };
 
   build-system = [
