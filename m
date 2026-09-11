From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywavelets: 1.9.0 -> 1.10.0
Date: Fri, 11 Sep 2026 10:53:19 +0000
Message-ID: <562243.patch.3eed183171c8@nixpkgs.nixlore.dev>
In-Reply-To: <562243@nixpkgs.nixlore.dev>
References: <562243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562243/commits/3eed183171c8d14ffb8b3f8e881e560d0a245663
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywavelets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywavelets/default.nix b/pkgs/development/python-modules/pywavelets/default.nix
index 2cda2fdc5002..1c352b0be139 100644
--- a/pkgs/development/python-modules/pywavelets/default.nix
+++ b/pkgs/development/python-modules/pywavelets/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pywavelets";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyWavelets";
     repo = "pywt";
     tag = "v${version}";
-    hash = "sha256-UVQWZPuOyUPcWI3cV2u+jQyAZN/RV3aKAT6BQxqRE4M=";
+    hash = "sha256-lzf/GVNJjPDd4r5KCddU3E7Ynn1UGrItf+eIt+xQmvo=";
   };
 
   build-system = [
