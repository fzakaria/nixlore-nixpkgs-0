From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-utils: 1.10.0 -> 1.11.1
Date: Thu, 08 Oct 2026 17:56:23 +0000
Message-ID: <571810.patch.80088cafc24e@nixpkgs.nixlore.dev>
In-Reply-To: <571810@nixpkgs.nixlore.dev>
References: <571810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571810/commits/80088cafc24e34bb902f0ed2c3dd4ce40452a7e8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sjourdois/wlr-utils/blob/v1.11.1/CHANGELOG.md
---
 pkgs/by-name/wl/wlr-utils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-utils/package.nix b/pkgs/by-name/wl/wlr-utils/package.nix
index aa9edc0c42a1..43178b4f9f7e 100644
--- a/pkgs/by-name/wl/wlr-utils/package.nix
+++ b/pkgs/by-name/wl/wlr-utils/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wlr-utils";
-  version = "1.10.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "sjourdois";
     repo = "wlr-utils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Js9AVq4OUg+CBPyOpETgBHRHAnjwcD16TWM6mgW099I=";
+    hash = "sha256-AVlZpmUA73UcZjLALHKEz+AhGP6MwqmHgAdamENosTE=";
   };
 
-  cargoHash = "sha256-CbZrbDybSPVMBwRHBkp1CyGIP8CDVl5no6SEv6VcY0I=";
+  cargoHash = "sha256-NaBFMTTlgEkiVtWbHQCuNUmmCPLZc7088AsTwbzSG5o=";
 
   nativeBuildInputs = [
     pkg-config
