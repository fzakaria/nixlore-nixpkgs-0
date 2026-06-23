From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.itg2-sm5: 1.1.0-unstable-2025-10-08 -> 1.1.0-unstable-2026-05-07
Date: Tue, 23 Jun 2026 03:36:01 +0000
Message-ID: <534453.patch.a3bf35b96341@nixpkgs.nixlore.dev>
In-Reply-To: <534453@nixpkgs.nixlore.dev>
References: <534453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534453/commits/a3bf35b96341126ae683cbf57ef49c4eaef44f49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/itg2-sm5.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/itg2-sm5.nix b/pkgs/by-name/it/itgmania/themes/itg2-sm5.nix
index 5234bfea09e5..bd7b8474c67e 100644
--- a/pkgs/by-name/it/itgmania/themes/itg2-sm5.nix
+++ b/pkgs/by-name/it/itgmania/themes/itg2-sm5.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "itg2-sm5";
-  version = "1.1.0-unstable-2025-10-08";
+  version = "1.1.0-unstable-2026-05-07";
 
   src = fetchFromGitHub {
     owner = "JoseVarelaP";
     repo = "In-The-Groove2-SM5";
-    rev = "e25f1a44efa55cd2247891f40633403910b75d21";
-    hash = "sha256-FMyT7ZA/1cqiClXDvD7CmJlOFaaWnPLuOuei6fsbzg8=";
+    rev = "07a71151b7170080902c3bf8118950ee4f410c01";
+    hash = "sha256-SpYR6U/ujQ7toHIgCp+ogF1LdnH41ikshEdEjhMxlj4=";
   };
 
   postInstall = ''
