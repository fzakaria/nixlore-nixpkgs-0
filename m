From: "yadokani389" <yadokani389@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: disable test_grayscale that requires network
Date: Wed, 27 Aug 2025 14:16:14 +0000
Message-ID: <437534.patch.839a5f97f785@nixpkgs.nixlore.dev>
In-Reply-To: <437534@nixpkgs.nixlore.dev>
References: <437534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437534/commits/839a5f97f785fe06778e81e00ede9e2ecb94ed3f
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 04048239733f..869cc9b58dc5 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -102,6 +102,7 @@ buildPythonPackage rec {
     "test_yolov10"
     "test_yoloe"
     "test_multichannel"
+    "test_grayscale"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Fatal Python error: Aborted
