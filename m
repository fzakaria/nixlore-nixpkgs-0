From: "clementpoiret" <poiret.clement@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibiman: 0.13.1 -> 0.14.1
Date: Wed, 01 Oct 2025 10:16:17 +0000
Message-ID: <447697.patch.e72de9103b37@nixpkgs.nixlore.dev>
In-Reply-To: <447697@nixpkgs.nixlore.dev>
References: <447697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447697/commits/e72de9103b37b86c0d6ddd9aed9174825cbbad93
X-GitHub-Login: clementpoiret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bibiman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bibiman/package.nix b/pkgs/by-name/bi/bibiman/package.nix
index 1fa133b69ce3..bfeda668ea72 100644
--- a/pkgs/by-name/bi/bibiman/package.nix
+++ b/pkgs/by-name/bi/bibiman/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "bibiman";
-  version = "0.13.1";
+  version = "0.14.1";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "lukeflo";
     repo = "bibiman";
     tag = "v${version}";
-    hash = "sha256-MdUabJQ5x3/n7dfbIjAqK9hDQ+lLNOtXknY4fTSW67Q=";
+    hash = "sha256-ni984OrzqwWBmN7UwTRzhK/pjPziB6yrLTt2V8g8qeQ=";
   };
 
-  cargoHash = "sha256-FARk/BCssI35aS4yxUnfGoV6C3i4/a/LQcEMIKD29Ac=";
+  cargoHash = "sha256-PX/0c0CH+MWhU/TStbB/CeQrF0uCzn7MhhHhAx29IYQ=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
