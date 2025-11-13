From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-livesplit-one: 0.4.1 -> 0.5.3
Date: Thu, 13 Nov 2025 01:58:51 +0000
Message-ID: <461113.patch.d6a63fdebcb7@nixpkgs.nixlore.dev>
In-Reply-To: <461113@nixpkgs.nixlore.dev>
References: <461113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461113/commits/d6a63fdebcb7206e81924ac2b608b824c7e144ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-livesplit-one/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
index ebb0c3dc863e..350fdb823660 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "obs-livesplit-one";
-  version = "0.4.1";
+  version = "0.5.3";
 
   src = fetchFromGitHub {
     owner = "LiveSplit";
     repo = "obs-livesplit-one";
     rev = "v${version}";
-    sha256 = "sha256-4Ar4ChSl226BVFyAnqpWDLxsZF63bxl++sWD+6aENW8=";
+    sha256 = "sha256-yK2o3W2rwalPbmPOiB4M6tuBBSxl9ztaWqvUqeoTqVg=";
   };
 
-  cargoHash = "sha256-e0FDa72vzRb5AMVmtkvAkiQ5GUXsq0LekqF+wDYDsr8=";
+  cargoHash = "sha256-a3G/3R+Y5EPf0Gf40U2/Iehbqvsf6KzD2Vv/zqF/h/k=";
 
   nativeBuildInputs = [
     cmake
