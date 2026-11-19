From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oo7: 0.7.1 -> 0.7.2 https://github.com/linux-credentials/oo7/releases/tag/0.7.2
Date: Thu, 19 Nov 2026 17:20:28 +0000
Message-ID: <590526.patch.c197b67d9239@nixpkgs.nixlore.dev>
In-Reply-To: <590526@nixpkgs.nixlore.dev>
References: <590526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590526/commits/c197b67d9239d19a6d7ad676290e34ab259b5132
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/oo7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oo/oo7/package.nix b/pkgs/by-name/oo/oo7/package.nix
index 620e7f554d9a..20b420b3d2dd 100644
--- a/pkgs/by-name/oo/oo7/package.nix
+++ b/pkgs/by-name/oo/oo7/package.nix
@@ -10,20 +10,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oo7";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "linux-credentials";
     repo = "oo7";
     tag = finalAttrs.version;
-    hash = "sha256-mwmMCr3qmkMnm0L0W5XDJawM2GtM4SIXqtJSfaW/pgY=";
+    hash = "sha256-SwE1UdSARKi3o0rnUa9jVbDOr88Vw6jDgcqeqHjWpSU=";
   };
 
   # TODO: this won't cover tests from the client crate
   # Additionally cargo-credential will also not be built here
   buildAndTestSubdir = "cli";
 
-  cargoHash = "sha256-K0S3J6i3tf/yeu8dkrIvoKlImyFq+JipDrLz5bFy8q4=";
+  cargoHash = "sha256-WTK3FbXHvF2+yD4gmsHGHNMgwkArjB2YxelYkuvEA0g=";
 
   nativeBuildInputs = [ pkg-config ];
 
