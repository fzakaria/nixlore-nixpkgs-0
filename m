From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylink-square: 1.6.0 -> 2.0.2
Date: Tue, 14 Jul 2026 06:21:08 +0000
Message-ID: <541707.patch.72aa5d93f8e1@nixpkgs.nixlore.dev>
In-Reply-To: <541707@nixpkgs.nixlore.dev>
References: <541707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541707/commits/72aa5d93f8e1b1d03a6ce06d156f1bdf088e6c47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylink-square/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylink-square/default.nix b/pkgs/development/python-modules/pylink-square/default.nix
index 117628ec4283..99f43f38c3b4 100644
--- a/pkgs/development/python-modules/pylink-square/default.nix
+++ b/pkgs/development/python-modules/pylink-square/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pylink-square";
-  version = "1.6.0";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "square";
     repo = "pylink";
     tag = "v${version}";
-    hash = "sha256-rkkdnpkl9UHcBDjp6lsFXR1zNn7tH1KeTQ7wV+yJ3m0=";
+    hash = "sha256-Jns5vh5Bj5QDy4MrFsBbV4FdtKp8Lb2VxBZR1OC0Mks=";
   };
 
   patches = [
