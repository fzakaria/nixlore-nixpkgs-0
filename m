From: "asimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coroot: 1.11.4 -> 1.14.6
Date: Sun, 28 Sep 2025 13:47:53 +0000
Message-ID: <446913.patch.4154d57b6769@nixpkgs.nixlore.dev>
In-Reply-To: <446913@nixpkgs.nixlore.dev>
References: <446913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446913/commits/4154d57b6769783d375d87827392eace8b68fadc
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coroot/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/coroot/package.nix b/pkgs/by-name/co/coroot/package.nix
index ea951e041537..0e709f68190f 100644
--- a/pkgs/by-name/co/coroot/package.nix
+++ b/pkgs/by-name/co/coroot/package.nix
@@ -11,19 +11,19 @@
 
 buildGoModule rec {
   pname = "coroot";
-  version = "1.11.4";
+  version = "1.14.6";
 
   src = fetchFromGitHub {
     owner = "coroot";
     repo = "coroot";
     rev = "v${version}";
-    hash = "sha256-m8rh969hac6D5KaSH5BvIQGJ+0qTAfyoK/cKCidt4N8=";
+    hash = "sha256-EV/wpj8xQD0YDh9ztUJPRPvB2cVozQnuF7PZ8wwd1M4=";
   };
 
-  vendorHash = "sha256-1yKb8CuNcwpHWC0eDIs2Ml3H7xGYaTCGxyrtuyLvd8c=";
+  vendorHash = "sha256-tLT2fCaljf96WyAu/gUS5wB8Et6daZhgFItEHSFhpOk=";
   npmDeps = fetchNpmDeps {
     src = "${src}/front";
-    hash = "sha256-inZV+iv837+7ntBae/oLSNLxpzoqEcJNPNdBE+osJHQ=";
+    hash = "sha256-O63am2CUJtf9JPcfVrYV5JPRBYwa/yBYopWFfuOKShs=";
   };
 
   nativeBuildInputs = [
