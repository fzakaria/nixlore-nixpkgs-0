From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-coreutils: 0.12.0 -> 0.13.0
Date: Fri, 20 Nov 2026 08:32:44 +0000
Message-ID: <590768.patch.5ccaa2eeac76@nixpkgs.nixlore.dev>
In-Reply-To: <590768@nixpkgs.nixlore.dev>
References: <590768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590768/commits/5ccaa2eeac76c7df0891d8e6e56d55752ccc4d47
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/uutils/coreutils/compare/0.12.0...0.13.0

Changelog: https://github.com/uutils/coreutils/releases/tag/0.13.0
---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index 41a7573ef6a0..a5f984b7f24e 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -19,14 +19,14 @@ assert selinuxSupport -> lib.meta.availableOn stdenv.hostPlatform libselinux;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uutils-coreutils";
-  version = "0.12.0";
+  version = "0.13.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "coreutils";
     tag = finalAttrs.version;
-    hash = "sha256-/Zi7/vh8hwniMxa+keYjW7KBeq3Xg2rqDlqyN2GOZN4=";
+    hash = "sha256-H6/WCCXekLIzL73t7S8pWxIIWh5ZH3FNXubZvJwxBB8=";
   };
 
   # error: linker `aarch64-linux-gnu-gcc` not found
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-aLnQOXiQD9IL6ZiBi/ENF0aHud0kCyHZrnetkV+ZTFE=";
+    hash = "sha256-62QcoeiM0NPqcq2vY/jfYgsH74KwDuJoVmHbiTgYMhE=";
   };
 
   buildInputs = lib.optionals selinuxSupport [
