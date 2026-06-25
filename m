From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvlcpp: 0.1.0-unstable-2024-02-04 -> 0.1.0-unstable-2026-04-16
Date: Thu, 25 Jun 2026 19:07:26 +0000
Message-ID: <535363.patch.cc19bd18527f@nixpkgs.nixlore.dev>
In-Reply-To: <535363@nixpkgs.nixlore.dev>
References: <535363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535363/commits/cc19bd18527f8674944435e6c54277b74c9c1742
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libvlcpp/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libvlcpp/package.nix b/pkgs/by-name/li/libvlcpp/package.nix
index 5aae8b619233..450acf0c48fd 100644
--- a/pkgs/by-name/li/libvlcpp/package.nix
+++ b/pkgs/by-name/li/libvlcpp/package.nix
@@ -2,26 +2,28 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  autoreconfHook,
   pkg-config,
   libvlc,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvlcpp";
-  version = "0.1.0-unstable-2024-02-04";
+  version = "0.1.0-unstable-2026-04-16";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "libvlcpp";
-    rev = "44c1f48e56a66c3f418175af1e1ef3fd1ab1b118";
-    hash = "sha256-nnS4DMz/2VciCrhOBGRb1+kDbxj+ZOnEtQmzs/TJ870=";
+    rev = "33214afee13df36dc46309ef5416d681b56db5b9";
+    hash = "sha256-PjJzFrvkmrTsBjzmEG6hNU8VzDlofQrdfTGFhxkVPWU=";
   };
 
   nativeBuildInputs = [
+    meson
+    ninja
     pkg-config
-    autoreconfHook
   ];
 
   propagatedBuildInputs = [
