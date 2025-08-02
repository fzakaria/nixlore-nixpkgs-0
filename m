From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flex-ndax: 0.4-20240818 -> 0.5-20250801.0
Date: Sat, 02 Aug 2025 11:53:17 +0000
Message-ID: <430351.patch.c6cdef73de3f@nixpkgs.nixlore.dev>
In-Reply-To: <430351@nixpkgs.nixlore.dev>
References: <430351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430351/commits/c6cdef73de3ffa325fde886f31b993a632b52ca9
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flex-ndax/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fl/flex-ndax/package.nix b/pkgs/by-name/fl/flex-ndax/package.nix
index abc0e79ff7cc..a851705be671 100644
--- a/pkgs/by-name/fl/flex-ndax/package.nix
+++ b/pkgs/by-name/fl/flex-ndax/package.nix
@@ -9,18 +9,18 @@
 
 buildGoModule rec {
   pname = "flex-ndax";
-  version = "0.4-20240818";
+  version = "0.5-20250801.0";
 
   src = fetchFromGitHub {
     owner = "kc2g-flex-tools";
     repo = "nDAX";
-    rev = "v${version}";
-    hash = "sha256-FCF22apO6uAc24H36SkvfKEKdyqY4l+j7ABdOnhZP6M=";
+    tag = "v${version}";
+    hash = "sha256-2yHv1FSikQuPamAwSzZB6+ZoblFoD/8Jnvhhv9OO+VY=";
   };
 
   buildInputs = [ libpulseaudio ];
 
-  vendorHash = "sha256-05LWJm4MoJqjJaFrBZvutKlqSTGl4dSp433AfHHO6LU=";
+  vendorHash = "sha256-saQjN2G4mhS4XAxZbPnP2+F6n4pWw5bMNlcb8xEs11M=";
 
   passthru.updateScript = nix-update-script { };
 
