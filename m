From: "Bloxx12" <charlie@charlieroot.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dix: 1.1.0 -> 1.2.1
Date: Tue, 15 Jul 2025 22:13:22 +0000
Message-ID: <425597.patch.4737c910028c@nixpkgs.nixlore.dev>
In-Reply-To: <425597@nixpkgs.nixlore.dev>
References: <425597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425597/commits/4737c910028c3b7ef7ab9e4d89290c990bf3f667
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dix/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/di/dix/package.nix b/pkgs/by-name/di/dix/package.nix
index b2eff77fb95f..38a6cbe60d88 100644
--- a/pkgs/by-name/di/dix/package.nix
+++ b/pkgs/by-name/di/dix/package.nix
@@ -7,17 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dix";
-  version = "1.1.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "bloxx12";
     repo = "dix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CCHWxQjronLhyt5MB2bb2vgmOgvjYaIr2HNbmUmT+gw=";
+    hash = "sha256-cSmxpzj5bNcMgfxJQiYwcwKjCrsTHxY+loRi+pzpFd4=";
   };
 
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-/3uL++0IEI2Yw3xrkS0UQmDZX3p0tQCqMyuUCcol1A0=";
+  cargoHash = "sha256-iYjDN3t1rZaZEm6TCUl/mZkVzxqYNHRTZkPipheG9EY=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
