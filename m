From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2025.12.0 -> 2025.12.2
Date: Fri, 12 Dec 2025 04:43:59 +0000
Message-ID: <470061.patch.e3b3c81b15a7@nixpkgs.nixlore.dev>
In-Reply-To: <470061@nixpkgs.nixlore.dev>
References: <470061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470061/commits/e3b3c81b15a72d74bb96c531ba1d30379340b302
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jdx/mise/compare/v2025.12.0...v2025.12.2
Changelog: https://github.com/jdx/mise/releases/tag/v2025.12.2

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 0ab5d6eb33cc..a3451956d660 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "mise";
-  version = "2025.12.0";
+  version = "2025.12.2";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     rev = "v${version}";
-    hash = "sha256-QQE8Dt/juQTf1E+zigOpqlQmpaiTWr+MTlLduCkjxDU=";
+    hash = "sha256-dAlz8aLkO/XL4CYPxiOD23kEB06QHJllQVtTiwGJKzw=";
   };
 
-  cargoHash = "sha256-su7HbmVEEUDvqj7147ATln+7ra/dgFCs8q1h+aWqh4Q=";
+  cargoHash = "sha256-UcnFrhcuouuPXYSqTmFJPI5AqtSNN3oZTwvIsyQ2MkE=";
 
   nativeBuildInputs = [
     installShellFiles
