From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-artifact: 0.23.3 -> 0.24.0
Date: Mon, 07 Dec 2026 18:16:03 +0000
Message-ID: <598863.patch.e88a70dac8b8@nixpkgs.nixlore.dev>
In-Reply-To: <598863@nixpkgs.nixlore.dev>
References: <598863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598863/commits/e88a70dac8b817f64a5a24ab63630439237e93a2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/radicle.norman.life/rad:z4VYyJ9KuwMNkXGQnmKuGPGKw3inv/tree/CHANGELOG.md
(cherry picked from commit d8db7b98f429743aa0bb23364f0c3968893a6222)
---
 pkgs/by-name/ra/radicle-artifact/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-artifact/package.nix b/pkgs/by-name/ra/radicle-artifact/package.nix
index 73e7d461b5dc..a163f6537e3a 100644
--- a/pkgs/by-name/ra/radicle-artifact/package.nix
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-artifact";
-  version = "0.23.3";
+  version = "0.24.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     seed = "radicle.norman.life";
     repo = "z4VYyJ9KuwMNkXGQnmKuGPGKw3inv";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-FB2VxpKXd/ZG4Ffk0IOWEi0GaURTvLGqjIQ0ipsNT84=";
+    hash = "sha256-tHAKbHMW0s6ogWjxdHfQQo8TKA0mKUoN8C56O3YbiwE=";
   };
 
-  cargoHash = "sha256-Kk5yKuNOEf3gu7XNzsQJ54tsCExg2uRzmp8LcVDAn0E=";
+  cargoHash = "sha256-D5gwIsbWoRPqJtfGbfHqB7+4hElz+m4tcY2tMxtFSYw=";
 
   nativeCheckInputs = [ gitMinimal ];
 
