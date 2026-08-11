From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mediapy: pin to ffmpeg_8-headless
Date: Tue, 11 Aug 2026 00:25:04 +0000
Message-ID: <551315.patch.5a29530a22d3@nixpkgs.nixlore.dev>
In-Reply-To: <551315@nixpkgs.nixlore.dev>
References: <551315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551315/commits/5a29530a22d30d3f04a97eb1187e50e88347dfc8
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mediapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mediapy/default.nix b/pkgs/development/python-modules/mediapy/default.nix
index 1081b0cc331e..aca87a7276c9 100644
--- a/pkgs/development/python-modules/mediapy/default.nix
+++ b/pkgs/development/python-modules/mediapy/default.nix
@@ -9,7 +9,7 @@
   numpy,
   pillow,
   absl-py,
-  ffmpeg-headless,
+  ffmpeg_8-headless,
   pytestCheckHook,
 }:
 
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     absl-py
-    ffmpeg-headless
+    ffmpeg_8-headless
     pytestCheckHook
   ];
 
