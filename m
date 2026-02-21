From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] microhs: 0.14.21.0 -> 0.15.3.0
Date: Sat, 21 Feb 2026 21:10:20 +0000
Message-ID: <492865.patch.167bfb3375f2@nixpkgs.nixlore.dev>
In-Reply-To: <492865@nixpkgs.nixlore.dev>
References: <492865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492865/commits/167bfb3375f29b736423e0d4f16fd413d7d1695f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microhs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/microhs/package.nix b/pkgs/by-name/mi/microhs/package.nix
index 509ca3cc99d5..3aaaec27e286 100644
--- a/pkgs/by-name/mi/microhs/package.nix
+++ b/pkgs/by-name/mi/microhs/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "microhs";
-  version = "0.14.21.0";
+  version = "0.15.3.0";
 
   src = fetchFromGitHub {
     owner = "augustss";
     repo = "MicroHs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tq8fjI3LCP4NWrmbMP0xyhY2fjRmsMCEvgfDQ/SB5Bo=";
+    hash = "sha256-JuqdArVzziJC4/QZLfPguXbd+ZiPD3bgf1mGYghkxy0=";
   };
 
   # mcabal doesn't seem to respect the make flag and fails with /homeless-shelter
