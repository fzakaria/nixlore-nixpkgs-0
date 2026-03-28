From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygithub: 2.8.1 -> 2.9.1
Date: Sat, 28 Mar 2026 03:52:32 +0000
Message-ID: <504282.patch.98e030d24340@nixpkgs.nixlore.dev>
In-Reply-To: <504282@nixpkgs.nixlore.dev>
References: <504282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504282/commits/98e030d243407a8239e22a207543cd30d6d060ff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygithub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygithub/default.nix b/pkgs/development/python-modules/pygithub/default.nix
index 7619f8900720..b17414d5436c 100644
--- a/pkgs/development/python-modules/pygithub/default.nix
+++ b/pkgs/development/python-modules/pygithub/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pygithub";
-  version = "2.8.1";
+  version = "2.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PyGithub";
     repo = "PyGithub";
     tag = "v${version}";
-    hash = "sha256-36taxa95WrpQw0UUlmnWX4XFslAAuuoousxNh5O5uDA=";
+    hash = "sha256-pMk9SvUdqXr5L/cIbJhljE+XY5B/Mwu7xulDYGARrfc=";
   };
 
   build-system = [
