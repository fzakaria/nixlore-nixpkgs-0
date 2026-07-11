From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.editdistpy: 0.1.6 -> 0.2.0
Date: Sat, 11 Jul 2026 15:24:55 +0000
Message-ID: <540785.patch.bcc3e1df00c1@nixpkgs.nixlore.dev>
In-Reply-To: <540785@nixpkgs.nixlore.dev>
References: <540785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540785/commits/bcc3e1df00c18dcace21eae316e3be5aaa00de69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/editdistpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/editdistpy/default.nix b/pkgs/development/python-modules/editdistpy/default.nix
index 1ff194c42743..1317f6b5aca7 100644
--- a/pkgs/development/python-modules/editdistpy/default.nix
+++ b/pkgs/development/python-modules/editdistpy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "editdistpy";
-  version = "0.1.6";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mammothb";
     repo = "editdistpy";
     tag = "v${version}";
-    hash = "sha256-bUdwhMFDIhHuIlcqIZt6mSh8xwW/2igw0QiWGvQBLC8=";
+    hash = "sha256-lJ370X8JWzJWJzZc2mPZkWOWONDRwm/pGKAL2vGpBLw=";
   };
 
   build-system = [
