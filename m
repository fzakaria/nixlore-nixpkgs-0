From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: 1.19.1 -> 1.19.2
Date: Tue, 13 Oct 2026 12:37:54 +0000
Message-ID: <573581.patch.9d0c7c5fc7aa@nixpkgs.nixlore.dev>
In-Reply-To: <573581@nixpkgs.nixlore.dev>
References: <573581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573581/commits/9d0c7c5fc7aa5ebfee70bf030b1dce6c13bfc86d
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

https://github.com/gleam-lang/gleam/blob/v1.19.2/CHANGELOG.md
---
 pkgs/by-name/gl/gleam/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 3b55370832e5..989be3a944d6 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gleam";
-  version = "1.19.1";
+  version = "1.19.2";
 
   src = fetchFromGitHub {
     owner = "gleam-lang";
     repo = "gleam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hgi/t4xqQknvx2i1ulcs1pc7iQUP0TQHuRksNyc4F88=";
+    hash = "sha256-L7M1/nGDiB4D+yX1cjQ7mqNQ7YuC1BctLXEvnNjPz7A=";
   };
 
-  cargoHash = "sha256-XazhZxqFS+XZhynWH20H5c4yCHQUhi0fcwBrK00sHaM=";
+  cargoHash = "sha256-ZyxYe7O+XDcSuWGBACv3F8FNmdCfHwVUrwx34E1a5es=";
 
   nativeBuildInputs = [
     pkg-config
