From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 32.6.10 -> 32.8.0
Date: Mon, 07 Dec 2026 21:49:53 +0000
Message-ID: <598947.patch.782d86e3d292@nixpkgs.nixlore.dev>
In-Reply-To: <598947@nixpkgs.nixlore.dev>
References: <598947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598947/commits/782d86e3d2929ab76bbb38ca41fdb4f3fb39f3f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index fe6ffc5f332e..0105235cf100 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawio";
-  version = "32.6.10";
+  version = "32.8.0";
 
   src = fetchFromGitHub {
     owner = "jgraph";
     repo = "drawio-desktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-R8l0yxh7oyrjL/AbPE4xl2iwkM5czjGSIyApsTms1Y8=";
+    hash = "sha256-TRrttSRlVo0behg49KLBYP9axfOxS1K695jdcc9KDXY=";
   };
 
   # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchNpmDeps {
     src = finalAttrs.src;
-    hash = "sha256-N+htyaQHULcrZmSleIsmDB0GPxgod7OEhtHhl9PhSOQ=";
+    hash = "sha256-obm+/CPkBaNO/zIfo+wboGXXvAjTQL4Wxg/Blo2V5Dg=";
   };
 
   nativeBuildInputs = [
