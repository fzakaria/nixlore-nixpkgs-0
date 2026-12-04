From: "Andrew Prokhorenkov" <andrew.prokhorenkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: 0.173.0 -> 0.174.0
Date: Fri, 04 Dec 2026 06:46:08 +0000
Message-ID: <597367.patch.fb72152d49e0@nixpkgs.nixlore.dev>
In-Reply-To: <597367@nixpkgs.nixlore.dev>
References: <597367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597367/commits/fb72152d49e050e1af72114be38badcc7cfea920
X-GitHub-Login: m0nhawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index cbfe6ad1f1ed..54d0ae97a9ee 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -72,21 +72,21 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codex";
-  version = "0.173.0";
+  version = "0.174.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "codex";
     rev = finalAttrs.buildCommit;
-    hash = "sha256-zkDGLrm3Axi1raJlliepPzeS9PU2VwnlddFnrSr63x4=";
+    hash = "sha256-JkvW9yFohZqonbZNXoyEdsf7Sg1fEH7s1EmZZTN+l90=";
   };
 
   # Matching client/helper stamps; build_id() requires a full commit SHA.
-  buildCommit = "fcff6f6317b59220fa4a928b10c8f75cc706960d";
+  buildCommit = "2d42293d1d32079068f1e4ed8aa70fdbf146ec01";
 
   sourceRoot = "${finalAttrs.src.name}/codex-rs";
 
-  cargoHash = "sha256-yG1XYjACXbsDMaNe8rHYKJxi7NbGg09kJMb72FfwTvA=";
+  cargoHash = "sha256-5xsIONz9mIts27e/116pwa2e+zsQnvFSW6zQsFcJYwk=";
   # Disable bundled Opus so OPUS_LIB_DIR selects nixpkgs' libopus.
   cargoDeps =
     (rustPlatform.fetchCargoVendor {
