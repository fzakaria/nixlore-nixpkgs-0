From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrgears: 1.0.1-unstable-2026-01-20 -> 1.0.1-unstable-2026-09-06
Date: Mon, 14 Sep 2026 06:31:53 +0000
Message-ID: <563104.patch.6b5d7bb4c3a3@nixpkgs.nixlore.dev>
In-Reply-To: <563104@nixpkgs.nixlore.dev>
References: <563104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563104/commits/6b5d7bb4c3a3ba447fec1f8a1024dfa06010fe61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrgears/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
index 0bfdb8d85901..bfad870afae5 100644
--- a/pkgs/by-name/xr/xrgears/package.nix
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation {
   pname = "xrgears";
-  version = "1.0.1-unstable-2026-01-20";
+  version = "1.0.1-unstable-2026-09-06";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
     repo = "demos/xrgears";
-    rev = "034d3dbb17beb4e393f1524a8508fb353bafebea";
-    sha256 = "sha256-nbAwR4bFBSv2tYJgX3uH318uyRGfz9Qxsj+bAxagqIg=";
+    rev = "51ef6c779c8d3134d8df9eca1294779e61c8243f";
+    sha256 = "sha256-/j23NgqazHNKIJuRa05bycnvizifTUhth5XXI7HUNCw=";
   };
 
   nativeBuildInputs = [
