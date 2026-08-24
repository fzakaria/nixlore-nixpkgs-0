From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dependency-groups: 1.3.1 -> 1.3.2
Date: Mon, 24 Aug 2026 19:28:25 +0000
Message-ID: <556174.patch.e759d82dc5ae@nixpkgs.nixlore.dev>
In-Reply-To: <556174@nixpkgs.nixlore.dev>
References: <556174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556174/commits/e759d82dc5ae9c7e6e3a2acbc827ba8b8cec6b7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dependency-groups/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dependency-groups/default.nix b/pkgs/development/python-modules/dependency-groups/default.nix
index 6bfbe3e79977..21a06277d8b2 100644
--- a/pkgs/development/python-modules/dependency-groups/default.nix
+++ b/pkgs/development/python-modules/dependency-groups/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "dependency-groups";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pypa";
     repo = "dependency-groups";
     tag = version;
-    hash = "sha256-suuSx3zf0Y45FJdH8Cb6N7hcvPnzleREpHhtdiG2CLg=";
+    hash = "sha256-qjWvUKUfxYnSUUU3zuS27/a9lxvrHC/qams+XULvxxI=";
   };
 
   build-system = [
