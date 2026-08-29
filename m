From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peakrdl-rust: 0.7.3 -> 0.7.4
Date: Sat, 29 Aug 2026 14:42:31 +0000
Message-ID: <557716.patch.0c5b5bc39760@nixpkgs.nixlore.dev>
In-Reply-To: <557716@nixpkgs.nixlore.dev>
References: <557716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557716/commits/0c5b5bc39760b16549eada709a3588b61551ad57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peakrdl-rust/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-rust/default.nix b/pkgs/development/python-modules/peakrdl-rust/default.nix
index 31e0d933844f..c48e9f2b2dcd 100644
--- a/pkgs/development/python-modules/peakrdl-rust/default.nix
+++ b/pkgs/development/python-modules/peakrdl-rust/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "peakrdl-rust";
-  version = "0.7.3";
+  version = "0.7.4";
 
   pyproject = true;
 
@@ -18,7 +18,7 @@ buildPythonPackage (finalAttrs: {
     owner = "darsor";
     repo = "PeakRDL-rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1rdTz3w1SEDFWpTjKIk9eLgj3F09lDOMqqdUf8iDd7g=";
+    hash = "sha256-Liv492gA+TQGs/+yMjjJkG/im69IJJUu0yr/19jVY0w=";
   };
 
   build-system = [ uv-build ];
