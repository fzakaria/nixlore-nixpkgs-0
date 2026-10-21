From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] stardust-xr-server: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 20:51:51 +0000
Message-ID: <577010.patch.e892e7605b15@nixpkgs.nixlore.dev>
In-Reply-To: <577010@nixpkgs.nixlore.dev>
References: <577010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577010/commits/e892e7605b1534939f6ef0efe5c66fc6c022175e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index 9490b012cc30..58a4638aa829 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -18,13 +18,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-server";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-ntVc5fc1qMjR1FDqoNq35Y6PkG9VPNDVplyTpO6VhKA=";
+    hash = "sha256-tQOjYiUDXvZdDV+7DcdLLGMIDTVy975Bo9Zf5aPyYKc=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./fix-seat-unwrap-panic.patch
   ];
 
-  cargoHash = "sha256-5HQkrkupBohmopGJh9t3JndVTU6cjbW0LgtBPb+YAr0=";
+  cargoHash = "sha256-Y8OnHdyXGup1/AzPhdm97bt1gsgl2d7N2dIR2FN/+EA=";
 
   __structuredAttrs = true;
   nativeBuildInputs = [
