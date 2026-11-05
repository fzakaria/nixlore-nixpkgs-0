From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaldi-native-fbank: 1.22.4 -> 1.22.5
Date: Thu, 05 Nov 2026 05:51:18 +0000
Message-ID: <583479.patch.9d6127c42a53@nixpkgs.nixlore.dev>
In-Reply-To: <583479@nixpkgs.nixlore.dev>
References: <583479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583479/commits/9d6127c42a539ec155447f0213ea76ab95e3c3e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/kaldi-native-fbank/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaldi-native-fbank/default.nix b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
index 81a204ae45f8..fa27c6ae15bc 100644
--- a/pkgs/development/python-modules/kaldi-native-fbank/default.nix
+++ b/pkgs/development/python-modules/kaldi-native-fbank/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "kaldi-native-fbank";
-  version = "1.22.4";
+  version = "1.22.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "csukuangfj";
     repo = "kaldi-native-fbank";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dHXlGQ3/v68lXub5XDI5VuFd7Ij/qO92dP4czdITrx0=";
+    hash = "sha256-xcJvM4gsBv5K5ZZNQdV3AfdBRSyVFPoemjejrY8yoNM=";
   };
 
   build-system = [
