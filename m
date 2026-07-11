From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abtop: 0.5.1 -> 0.5.3
Date: Sat, 11 Jul 2026 11:27:58 +0000
Message-ID: <540714.patch.308f8d9a3ac2@nixpkgs.nixlore.dev>
In-Reply-To: <540714@nixpkgs.nixlore.dev>
References: <540714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540714/commits/308f8d9a3ac21b79164274e027ee89c2f3976c84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ab/abtop/package.nix b/pkgs/by-name/ab/abtop/package.nix
index 725caaea0152..9d4b703b9b6a 100644
--- a/pkgs/by-name/ab/abtop/package.nix
+++ b/pkgs/by-name/ab/abtop/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "abtop";
-  version = "0.5.1";
+  version = "0.5.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "graykode";
     repo = "abtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2m0FYv2HouFqnmDaG6ounc8VJxlEK3N3uTBZyNiFwzI=";
+    hash = "sha256-LvN+q7JwmvtbroocoRBEug/J5OZTXwHEPAiaRkj16lM=";
   };
 
-  cargoHash = "sha256-0sAjql2pH41dHdmV0uC4jjj6J1OFjMdEY1B+4C4id3Y=";
+  cargoHash = "sha256-o5ZHURx+OAQkd7S0TzkLQG5ZsR5HMaqfl8sp639axbg=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
