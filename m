From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containeryard: 0.4.0 -> 0.4.1
Date: Sat, 10 Oct 2026 02:16:57 +0000
Message-ID: <572319.patch.a008e468127b@nixpkgs.nixlore.dev>
In-Reply-To: <572319@nixpkgs.nixlore.dev>
References: <572319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572319/commits/a008e468127bf23234dfde1d48e6c82bf30bced1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containeryard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
index 32d0cc811532..923d263fd993 100644
--- a/pkgs/by-name/co/containeryard/package.nix
+++ b/pkgs/by-name/co/containeryard/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "containeryard";
-  version = "0.4.0";
+  version = "0.4.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mcmah309";
     repo = "containeryard";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fWbrzIqn0KIHDiIrX7ZGgV9sSy2L0NQTDx8w0kCcwR0=";
+    hash = "sha256-njd2tiQK920xpp8dFTKgUHJuy/VJf7Fh8uQEz+7DYQk=";
   };
 
-  cargoHash = "sha256-GPhtHezpWYzyjMEpyDDLGOan2HPkB4PoTCSM4N9BpuI=";
+  cargoHash = "sha256-Ix6KK2pnWkg8sT2c+Y59kIciFfB3BZ7keWwH9w45Myw=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
