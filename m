From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abtop: 0.5.3 -> 0.5.5
Date: Tue, 15 Sep 2026 10:28:19 +0000
Message-ID: <563534.patch.08f581902fa2@nixpkgs.nixlore.dev>
In-Reply-To: <563534@nixpkgs.nixlore.dev>
References: <563534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563534/commits/08f581902fa29910bf99bb63cd0c78e3f20c8efa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ab/abtop/package.nix b/pkgs/by-name/ab/abtop/package.nix
index 9d4b703b9b6a..b70ecf3360f2 100644
--- a/pkgs/by-name/ab/abtop/package.nix
+++ b/pkgs/by-name/ab/abtop/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "abtop";
-  version = "0.5.3";
+  version = "0.5.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "graykode";
     repo = "abtop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LvN+q7JwmvtbroocoRBEug/J5OZTXwHEPAiaRkj16lM=";
+    hash = "sha256-8dBAdaZ6SkSSktmk/KejnTJDikEQj1jBQ2LoiK54Pzk=";
   };
 
-  cargoHash = "sha256-o5ZHURx+OAQkd7S0TzkLQG5ZsR5HMaqfl8sp639axbg=";
+  cargoHash = "sha256-EGx/k79B5ceC8/EFfVH9HtZUedkRNsV74vdyAPxh8ro=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
