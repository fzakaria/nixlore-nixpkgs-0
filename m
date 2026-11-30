From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rosbags: 0.11.9 -> 0.11.11
Date: Mon, 30 Nov 2026 15:45:03 +0000
Message-ID: <595625.patch.b5d6ac054bee@nixpkgs.nixlore.dev>
In-Reply-To: <595625@nixpkgs.nixlore.dev>
References: <595625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595625/commits/b5d6ac054beeb65cf8bcde7ff35e22db70ae6635
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rosbags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
index 153ac2e46943..5626f680e472 100644
--- a/pkgs/development/python-modules/rosbags/default.nix
+++ b/pkgs/development/python-modules/rosbags/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rosbags";
-  version = "0.11.9";
+  version = "0.11.11";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "ternaris";
     repo = "rosbags";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EPRmlAm44TVAcYTGzKob5GsxjMNJQ4RA9XY65c3Lbeo=";
+    hash = "sha256-c1xQRWVewh7ZUGpJHNmP5PWUylHOzOtZM2xVs2Q5V4k=";
   };
 
   build-system = [
