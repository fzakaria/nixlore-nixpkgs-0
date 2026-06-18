From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] piper: 0.8 -> 0.8-unstable-2026-07-21
Date: Thu, 18 Jun 2026 15:11:32 +0000
Message-ID: <533006.patch.a5d3be9f35b3@nixpkgs.nixlore.dev>
In-Reply-To: <533006@nixpkgs.nixlore.dev>
References: <533006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533006/commits/a5d3be9f35b3de1bab254478b235d7fc7b78f95c
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piper/package.nix b/pkgs/by-name/pi/piper/package.nix
index 865db8130cb5..7329084643bb 100644
--- a/pkgs/by-name/pi/piper/package.nix
+++ b/pkgs/by-name/pi/piper/package.nix
@@ -18,15 +18,15 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "piper";
-  version = "0.8";
+  version = "0.8-unstable-2026-07-21";
 
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "libratbag";
     repo = "piper";
-    rev = finalAttrs.version;
-    hash = "sha256-j58fL6jJAzeagy5/1FmygUhdBm+PAlIkw22Rl/fLff4=";
+    rev = "452f46ce861948cacdf0f7948964e67a29d027b9";
+    hash = "sha256-0PLf8YZmEV1SQcEMEa0fm9GZkrD8jvtNG+iIeqRkJJw=";
   };
 
   nativeBuildInputs = [
