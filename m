From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: 1.1.16 -> 1.1.18
Date: Sat, 17 Oct 2026 03:24:21 +0000
Message-ID: <575105.patch.3b096b988cd4@nixpkgs.nixlore.dev>
In-Reply-To: <575105@nixpkgs.nixlore.dev>
References: <575105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575105/commits/3b096b988cd42b98ee17cef224500530bc339169
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmfit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 411e4ff476b7..480e1e469ace 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
-  version = "1.1.16";
+  version = "1.1.18";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AlexsJones";
     repo = "llmfit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EMCtdgfR4y9+UY3byg+jYUhkcWpt1ZU8/CIOHnMY3UQ=";
+    hash = "sha256-/72n/ToFDX3+ttkO6Ojek6rtYil4tG1lBbh0Jgd3T1U=";
   };
 
-  cargoHash = "sha256-aQEThRrqTh4m3KMJqCU4vcMGrQiIR23yiSibTIAywB8=";
+  cargoHash = "sha256-Kbe17m9qOmhEs8vfJq3HSAcitECj3YVK6LiDsuWrQTA=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
