From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-09-25 -> 0.4.0-unstable-2026-10-26
Date: Thu, 29 Oct 2026 02:33:30 +0000
Message-ID: <580351.patch.6017d3c9941c@nixpkgs.nixlore.dev>
In-Reply-To: <580351@nixpkgs.nixlore.dev>
References: <580351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580351/commits/6017d3c9941ce8b5282b08968750890bfced7a75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 82b630badff7..116a17d14674 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -12,14 +12,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-09-25";
+  version = "0.4.0-unstable-2026-10-26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "67f5e10f229769023f83c707b8152355b6d90819";
-    hash = "sha256-g4otWAm8E+9/CZjO/tuUm2oH+LU00wGsaDfaCwS9egw=";
+    rev = "0b4076d9b19a2a133d11f31546cff8153b39eb89";
+    hash = "sha256-leElCq3D0crog3206nduFAh1LfoJWRdNWsOExaM30zk=";
   };
 
   nativeBuildInputs = [
