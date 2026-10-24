From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastbencode: 0.3.11 -> 0.3.12
Date: Sat, 24 Oct 2026 15:47:33 +0000
Message-ID: <578356.patch.1f6b3f6e9c5c@nixpkgs.nixlore.dev>
In-Reply-To: <578356@nixpkgs.nixlore.dev>
References: <578356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578356/commits/1f6b3f6e9c5c394cada51b55f00446a4c3167742
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastbencode/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
index 8b3a9a9ff815..60a1751bb596 100644
--- a/pkgs/development/python-modules/fastbencode/default.nix
+++ b/pkgs/development/python-modules/fastbencode/default.nix
@@ -12,19 +12,19 @@
 
 buildPythonPackage rec {
   pname = "fastbencode";
-  version = "0.3.11";
+  version = "0.3.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "breezy-team";
     repo = "fastbencode";
     tag = "v${version}";
-    hash = "sha256-hQwu0VKJ6tp155meE5JXbk5xEmcfktBHgUqVJYs2exM=";
+    hash = "sha256-LJtGFpmpP3OmRKZp4HUIlLXzpQpP7/bhvVXPR1Ihz6I=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-QHu3ryg7beYVBSWFxkX7CaJLcsrmGpGAm9Ee9ZHKTgk=";
+    hash = "sha256-q936+CAqDxrzAo39lDBi4bEJCqtn+hmcrWQiep537os=";
   };
 
   nativeBuildInputs = [
