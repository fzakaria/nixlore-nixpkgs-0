From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cista: 0.15 -> 0.16
Date: Sat, 06 Sep 2025 15:14:44 +0000
Message-ID: <440689.patch.01ff5dbb4a00@nixpkgs.nixlore.dev>
In-Reply-To: <440689@nixpkgs.nixlore.dev>
References: <440689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440689/commits/01ff5dbb4a007e42cc25e6c2832d376501aeee74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cista/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cista/package.nix b/pkgs/by-name/ci/cista/package.nix
index b1822ae7bbd0..d5338afc7b72 100644
--- a/pkgs/by-name/ci/cista/package.nix
+++ b/pkgs/by-name/ci/cista/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cista";
-  version = "0.15";
+  version = "0.16";
 
   src = fetchFromGitHub {
     owner = "felixguendling";
     repo = "cista";
     rev = "v${version}";
-    sha256 = "sha256-+DcxnckoXVSc+gXt21fxKkx4J1khLsQPuxYH9CBRrfE=";
+    sha256 = "sha256-Q7IDQckFa/iMZ/f3Bim/yWyKCGqsNxJJ5C9PTToFZYI=";
   };
 
   nativeBuildInputs = [ cmake ];
