From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] cargo-sweep: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:40 +0000
Message-ID: <472429.patch.a716df626478@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/a716df62647847c8f86b3607eec9294ab00ca8ff
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sweep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-sweep/package.nix b/pkgs/by-name/ca/cargo-sweep/package.nix
index 03ae04c8b331..2ef3124650aa 100644
--- a/pkgs/by-name/ca/cargo-sweep/package.nix
+++ b/pkgs/by-name/ca/cargo-sweep/package.nix
@@ -19,9 +19,9 @@ rustPlatform.buildRustPackage rec {
 
   checkFlags = [
     # Requires a rustup toolchain to be installed.
-    "--skip check_toolchain_listing_on_multiple_projects"
+    "--skip=check_toolchain_listing_on_multiple_projects"
     # Does not work with a `--target` build in the environment
-    "--skip empty_project_output"
+    "--skip=empty_project_output"
   ];
 
   meta = {
