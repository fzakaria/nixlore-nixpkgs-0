From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-artifact: 0.23.3 -> 0.24.0
Date: Mon, 07 Dec 2026 18:16:13 +0000
Message-ID: <598864.patch.f0227516cb8d@nixpkgs.nixlore.dev>
In-Reply-To: <598864@nixpkgs.nixlore.dev>
References: <598864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598864/commits/f0227516cb8d5a2ea3b70b628753655e2d7dfac4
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
index 346dae44f4f9..61b4a87fd225 100644
--- a/pkgs/by-name/ra/radicle-artifact/package.nix
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-artifact";
-  version = "0.23.3";
+  version = "0.24.0";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     seed = "radicle.norman.life";
     repo = "z4VYyJ9KuwMNkXGQnmKuGPGKw3inv";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-FB2VxpKXd/ZG4Ffk0IOWEi0GaURTvLGqjIQ0ipsNT84=";
+    hash = "sha256-tHAKbHMW0s6ogWjxdHfQQo8TKA0mKUoN8C56O3YbiwE=";
   };
 
-  cargoHash = "sha256-Kk5yKuNOEf3gu7XNzsQJ54tsCExg2uRzmp8LcVDAn0E=";
+  cargoHash = "sha256-D5gwIsbWoRPqJtfGbfHqB7+4hElz+m4tcY2tMxtFSYw=";
 
   nativeBuildInputs = [ pkg-config ];
 
