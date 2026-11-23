From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluetui: 0.8.2 -> 0.8.3
Date: Mon, 23 Nov 2026 01:25:39 +0000
Message-ID: <591929.patch.c05288cc878a@nixpkgs.nixlore.dev>
In-Reply-To: <591929@nixpkgs.nixlore.dev>
References: <591929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591929/commits/c05288cc878a727ed7695f992bf2232e4747f1d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/bluetui/package.nix b/pkgs/by-name/bl/bluetui/package.nix
index f077b0e97b35..4ded3aec86a5 100644
--- a/pkgs/by-name/bl/bluetui/package.nix
+++ b/pkgs/by-name/bl/bluetui/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bluetui";
-  version = "0.8.2";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "pythops";
     repo = "bluetui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-gOmPWkn5RznvmxPsAJUFXYNTBoZV/v42S3w1bpZeWt0=";
+    hash = "sha256-4qQx2njOqA2RABOoMCDTU+t0ZB4iscqJxjyTuKOJjdw=";
   };
 
-  cargoHash = "sha256-dWDkbje4JtGnRWsnmiLZ4GI3ZfL9cImp+9Pb+nzSyLA=";
+  cargoHash = "sha256-CRpKBRvyZjo/zwoTigGRdztg86NhCijS7Da2w9CbyQM=";
 
   nativeBuildInputs = [
     pkg-config
