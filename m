From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool: 0.6.6 -> 0.6.7
Date: Wed, 18 Nov 2026 08:41:58 +0000
Message-ID: <589820.patch.4ddb49d8cae8@nixpkgs.nixlore.dev>
In-Reply-To: <589820@nixpkgs.nixlore.dev>
References: <589820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589820/commits/4ddb49d8cae815f6eafae940b3ac85862fa33a5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
index 3137fb9d1e2c..7967fd27bbd5 100644
--- a/pkgs/by-name/fr/framework-tool/package.nix
+++ b/pkgs/by-name/fr/framework-tool/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "framework-tool";
-  version = "0.6.6";
+  version = "0.6.7";
 
   src = fetchFromGitHub {
     owner = "FrameworkComputer";
     repo = "framework-system";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AcATahEiCiXUNC4k9dCW6doGchjdvg6Kc7VjaOYyFGk=";
+    hash = "sha256-r/WkdEmvz9Rva6e2to+Tp2oXCLzK94P2odL/o/4GM1A=";
   };
 
-  cargoHash = "sha256-gc/diU6reAaFnar1HZ4tMzYsGo8k3LH35g9Er5T8xas=";
+  cargoHash = "sha256-JMVuDerKrNW795qMNzzpeViJEVaGoLevNLaup6705og=";
 
   nativeBuildInputs = [ pkg-config ];
 
