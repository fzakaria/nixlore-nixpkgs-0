From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gleam: 1.19.0 -> 1.19.1
Date: Tue, 13 Oct 2026 17:53:48 +0000
Message-ID: <573704.patch.38f35c830f7c@nixpkgs.nixlore.dev>
In-Reply-To: <573704@nixpkgs.nixlore.dev>
References: <573704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573704/commits/38f35c830f7ccbff39d9ab97abb17e94f416f5ea
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/gleam-lang/gleam/blob/v1.19.1/CHANGELOG.md
(cherry picked from commit c74e8afdc08f8914a50595e679af9f98a4774c5f)
---
 pkgs/by-name/gl/gleam/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 385172aba0d5..c98839bb0e50 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
-  version = "1.19.0";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "gleam-lang";
     repo = "gleam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uMD1ZI8A0gdQbIFvJ9q9CVSJ+jvxJiCzdJ1d2r/BHys=";
+    hash = "sha256-hgi/t4xqQknvx2i1ulcs1pc7iQUP0TQHuRksNyc4F88=";
   };
 
-  cargoHash = "sha256-TZWaKlgdKKM7IUjYu96rbgWsNjHW16E+UKleB68yIh0=";
+  cargoHash = "sha256-XazhZxqFS+XZhynWH20H5c4yCHQUhi0fcwBrK00sHaM=";
 
   nativeBuildInputs = [
     pkg-config
