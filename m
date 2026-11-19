From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sort: 2.1.4 -> 2.1.5
Date: Thu, 19 Nov 2026 23:46:31 +0000
Message-ID: <590667.patch.2d081a1c7a1d@nixpkgs.nixlore.dev>
In-Reply-To: <590667@nixpkgs.nixlore.dev>
References: <590667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590667/commits/2d081a1c7a1d1499f1ea54cb47953a365c5ae348
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sort/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-sort/package.nix b/pkgs/by-name/ca/cargo-sort/package.nix
index 9d4e5c221d23..70d6148b1c73 100644
--- a/pkgs/by-name/ca/cargo-sort/package.nix
+++ b/pkgs/by-name/ca/cargo-sort/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-sort";
-  version = "2.1.4";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "devinr528";
     repo = "cargo-sort";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-xT+fWwd92Ll9zcz7FKpQbHKjUGXNOSuCGpFuJ3DQTJY=";
+    sha256 = "sha256-jmENzRsq6BrITQbubvw+1EeB6Xclxr9H+FuGq61k6+Q=";
   };
 
-  cargoHash = "sha256-ygMtfhwoUEIZx+q6KB5yOr8/Fj5FRMIs7dXlYDUKb2U=";
+  cargoHash = "sha256-XnllAeHV2fDsGQgegaM93C6NwhamQ4qQGa8NRGARxGA=";
 
   meta = {
     description = "Tool to check that your Cargo.toml dependencies are sorted alphabetically";
