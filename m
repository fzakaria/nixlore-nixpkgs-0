From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.integers: 0.7.0 -> 0.8.0
Date: Wed, 20 May 2026 01:14:03 +0000
Message-ID: <522112.patch.7d2ff9cd16b4@nixpkgs.nixlore.dev>
In-Reply-To: <522112@nixpkgs.nixlore.dev>
References: <522112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522112/commits/7d2ff9cd16b48e6f6f6ef0e05fcd1b727adb8062
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/integers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/integers/default.nix b/pkgs/development/ocaml-modules/integers/default.nix
index ffcbd6fb3130..04e66f06e21d 100644
--- a/pkgs/development/ocaml-modules/integers/default.nix
+++ b/pkgs/development/ocaml-modules/integers/default.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "integers";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "ocamllabs";
     repo = "ocaml-integers";
     rev = finalAttrs.version;
-    sha256 = "sha256-zuUgP1jOiVT0q6GisGpkqx7nybWbARgnAcU8NYqvCzA=";
+    sha256 = "sha256-pHbCXVE5J7rNbFIddqlWk7k5gagY87cgD/DQTM9ENw0=";
   };
 
   propagatedBuildInputs = [ stdlib-shims ];
