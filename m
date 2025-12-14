From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] python3Packages.pylion: update src to use github
Date: Sun, 14 Dec 2025 16:01:12 +0000
Message-ID: <470777.patch.664d606d162b@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/664d606d162b314d70147034b83dda81e5a1c1c6
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylion/default.nix b/pkgs/development/python-modules/pylion/default.nix
index f93a6078a364..1e2a0e5e768a 100644
--- a/pkgs/development/python-modules/pylion/default.nix
+++ b/pkgs/development/python-modules/pylion/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromBitbucket,
+  fetchFromGitHub,
   h5py,
   termcolor,
   pexpect,
@@ -15,7 +15,7 @@ buildPythonPackage {
   version = "0.5.3";
   format = "setuptools";
 
-  src = fetchFromBitbucket {
+  src = fetchFromGitHub {
     owner = "dtrypogeorgos";
     repo = "pylion";
     # Version is set in setup.cfg, but not in a git tag / bitbucket release
