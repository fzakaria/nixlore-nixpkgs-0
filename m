From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] xrgears: 1.0.1-unstable-2025-03-03 -> 1.0.1-unstable-2026-01-20
Date: Sun, 01 Feb 2026 20:33:38 +0000
Message-ID: <486021.patch.a179cb89cf81@nixpkgs.nixlore.dev>
In-Reply-To: <486021@nixpkgs.nixlore.dev>
References: <486021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486021/commits/a179cb89cf8118bb9fd98a705059b74f00a37f06
X-GitHub-Login: schnipseljagd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93bdbe98e200b49e29f3540437c6093eba2d55e7)
---
 pkgs/by-name/xr/xrgears/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xrgears/package.nix b/pkgs/by-name/xr/xrgears/package.nix
index 75f23f102616..0bfdb8d85901 100644
--- a/pkgs/by-name/xr/xrgears/package.nix
+++ b/pkgs/by-name/xr/xrgears/package.nix
@@ -20,14 +20,14 @@
 
 stdenv.mkDerivation {
   pname = "xrgears";
-  version = "1.0.1-unstable-2025-03-03";
+  version = "1.0.1-unstable-2026-01-20";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "monado";
     repo = "demos/xrgears";
-    rev = "caa21e13c2de83d33fb617c8f9b70a0d77c82453";
-    sha256 = "sha256-VAcH+3yokDnUbFYldQOrkUi+WgcTnk6gBeKScyAyv6c=";
+    rev = "034d3dbb17beb4e393f1524a8508fb353bafebea";
+    sha256 = "sha256-nbAwR4bFBSv2tYJgX3uH318uyRGfz9Qxsj+bAxagqIg=";
   };
 
   nativeBuildInputs = [
