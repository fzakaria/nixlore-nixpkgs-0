From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bencher-cli: 0.6.14 -> 0.6.16
Date: Mon, 09 Nov 2026 22:57:39 +0000
Message-ID: <585761.patch.2f8dc1b8478d@nixpkgs.nixlore.dev>
In-Reply-To: <585761@nixpkgs.nixlore.dev>
References: <585761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585761/commits/2f8dc1b8478dae35aafe86a73c9f069ab0ce4fc8
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bencher-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bencher-cli/package.nix b/pkgs/by-name/be/bencher-cli/package.nix
index 3cb6d6447bbd..09f8809b44ba 100644
--- a/pkgs/by-name/be/bencher-cli/package.nix
+++ b/pkgs/by-name/be/bencher-cli/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bencher-cli";
-  version = "0.6.14";
+  version = "0.6.16";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bencherdev";
     repo = "bencher";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xs+NX589bI0ORTJCxvzGnK3DOWpKzKsDAalil6mSto4=";
+    hash = "sha256-00ciVT9j50DAf+W7h2uSeb9KOErrzzLtal2qMvxYzzw=";
   };
 
-  cargoHash = "sha256-BBBAeb3iOzH3o3mHnByYpWkHFsf193mDb2K/8VelMYw=";
+  cargoHash = "sha256-nXP175Ix8YOEAgHBJzq+QvandMcN1AMgdNpt+5MRqi4=";
 
   nativeBuildInputs = [
     pkg-config
