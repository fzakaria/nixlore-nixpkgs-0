From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] obs-livesplit-one: 0.4.1 -> 0.4.2
Date: Tue, 24 Mar 2026 22:21:00 +0000
Message-ID: <503182.patch.287648eeb568@nixpkgs.nixlore.dev>
In-Reply-To: <503182@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182/commits/287648eeb56865daed0ebb016e7a19aab2684ce9
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 .../obs-studio/plugins/obs-livesplit-one/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
index ebb0c3dc863e..75dcf4ee4607 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "obs-livesplit-one";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "LiveSplit";
     repo = "obs-livesplit-one";
-    rev = "v${version}";
-    sha256 = "sha256-4Ar4ChSl226BVFyAnqpWDLxsZF63bxl++sWD+6aENW8=";
+    tag = "v${version}";
+    sha256 = "sha256-ClOvpa8tTR+BQ6tx5ihnfoIJJ7oVAHDllZ7ryzFe5RY=";
   };
 
-  cargoHash = "sha256-e0FDa72vzRb5AMVmtkvAkiQ5GUXsq0LekqF+wDYDsr8=";
+  cargoHash = "sha256-sRMFl09AW4VBT0oOIsVsCYdYlXUINnNjThYnySkSK+Q=";
 
   nativeBuildInputs = [
     cmake
