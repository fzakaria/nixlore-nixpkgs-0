From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaldi-native-fbank: 1.22.3 -> 1.22.4
Date: Sat, 24 Oct 2026 07:51:14 +0000
Message-ID: <578196.patch.7213195c2176@nixpkgs.nixlore.dev>
In-Reply-To: <578196@nixpkgs.nixlore.dev>
References: <578196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578196/commits/7213195c21766f272c3863e8b61c9245c07ec6bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/kaldi-native-fbank/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaldi-native-fbank/default.nix b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
index 3d1d2d78009a..81a204ae45f8 100644
--- a/pkgs/development/python-modules/kaldi-native-fbank/default.nix
+++ b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "kaldi-native-fbank";
-  version = "1.22.3";
+  version = "1.22.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "csukuangfj";
     repo = "kaldi-native-fbank";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wu4wM52T6NoQ1t5/iAyPtkEGnZki5P0jx0eYMFZMb5o=";
+    hash = "sha256-dHXlGQ3/v68lXub5XDI5VuFd7Ij/qO92dP4czdITrx0=";
   };
 
   build-system = [
