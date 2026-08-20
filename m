From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastai: 2.8.7 -> 2.8.8
Date: Thu, 20 Aug 2026 01:02:15 +0000
Message-ID: <554548.patch.05c9ec016fbc@nixpkgs.nixlore.dev>
In-Reply-To: <554548@nixpkgs.nixlore.dev>
References: <554548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554548/commits/05c9ec016fbcccc4afa72ab1363027361c76b22e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastai/default.nix b/pkgs/development/python-modules/fastai/default.nix
index d1c56ae43b0a..b5e510ab83fc 100644
--- a/pkgs/development/python-modules/fastai/default.nix
+++ b/pkgs/development/python-modules/fastai/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fastai";
-  version = "2.8.7";
+  version = "2.8.8";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +36,7 @@ buildPythonPackage (finalAttrs: {
     owner = "fastai";
     repo = "fastai";
     tag = finalAttrs.version;
-    hash = "sha256-qjBVqSVQV+v1Uc95Tz8NyLkKwCLdG+R7MkH+CugzY1Q=";
+    hash = "sha256-VqcJ33gVv3Nvau88ow8hg468slnmhKCy5EV3X2aL5lM=";
   };
 
   build-system = [
