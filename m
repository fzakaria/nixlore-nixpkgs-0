From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: 1.1.18 -> 1.1.20
Date: Tue, 10 Nov 2026 06:05:29 +0000
Message-ID: <585936.patch.5213b3131ca7@nixpkgs.nixlore.dev>
In-Reply-To: <585936@nixpkgs.nixlore.dev>
References: <585936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585936/commits/5213b3131ca7867343eb29890d3097b5ec1b9c78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmfit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index 480e1e469ace..a8b42c155300 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
-  version = "1.1.18";
+  version = "1.1.20";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AlexsJones";
     repo = "llmfit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/72n/ToFDX3+ttkO6Ojek6rtYil4tG1lBbh0Jgd3T1U=";
+    hash = "sha256-V6fGiSlaUdTohQ+Le+qPJ/k0FCaWAgbXZ6chMnS/0rA=";
   };
 
-  cargoHash = "sha256-Kbe17m9qOmhEs8vfJq3HSAcitECj3YVK6LiDsuWrQTA=";
+  cargoHash = "sha256-7OKNryw7bYbg6o/xTqxTy9znvqP5JboQPEYM9E0RmcI=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
