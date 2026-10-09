From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minijinja: 2.24.0 -> 3.0.0
Date: Fri, 09 Oct 2026 07:51:36 +0000
Message-ID: <572040.patch.57f7651b54e5@nixpkgs.nixlore.dev>
In-Reply-To: <572040@nixpkgs.nixlore.dev>
References: <572040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572040/commits/57f7651b54e5624e786d806ebb57b5eab681807d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minijinja/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minijinja/package.nix b/pkgs/by-name/mi/minijinja/package.nix
index 82025ae9d2d9..56a6202a4feb 100644
--- a/pkgs/by-name/mi/minijinja/package.nix
+++ b/pkgs/by-name/mi/minijinja/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "minijinja";
-  version = "2.24.0";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "mitsuhiko";
     repo = "minijinja";
     rev = finalAttrs.version;
-    hash = "sha256-Ebn/YiJK9pfYE+DwWR8nMpAckYCbN2C359wN/icJoAM=";
+    hash = "sha256-LaSKTh7iPCR+ikODRC3mEAn8Zcw/csbmJ+sJRXlX01w=";
   };
 
-  cargoHash = "sha256-PX3sk4veHYz9m0yQmIKmm6AtZpjzQ/a9HeL3i8oCaSo=";
+  cargoHash = "sha256-le0ZYhIlKU5EIcAKGLSHJm35OZMu3k/ibeNGdZzOaLk=";
 
   # The tests relies on the presence of network connection
   doCheck = false;
