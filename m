From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gwcs: 1.0.1 -> 1.0.4.dev
Date: Sun, 15 Feb 2026 12:24:00 +0000
Message-ID: <490649.patch.0e2c69ea36cb@nixpkgs.nixlore.dev>
In-Reply-To: <490649@nixpkgs.nixlore.dev>
References: <490649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490649/commits/0e2c69ea36cbffbad906bd8f26c625058acacb53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gwcs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gwcs/default.nix b/pkgs/development/python-modules/gwcs/default.nix
index 5f9d43c78d73..ec250da587f8 100644
--- a/pkgs/development/python-modules/gwcs/default.nix
+++ b/pkgs/development/python-modules/gwcs/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gwcs";
-  version = "1.0.1";
+  version = "1.0.4.dev";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spacetelescope";
     repo = "gwcs";
     tag = finalAttrs.version;
-    hash = "sha256-0iUnapBn8yDCx1tqHD10Ljid15yBuqlICyFuva2LNPk=";
+    hash = "sha256-YPdAjPeJHDy9I+JSL+ziNxrX0egd4+JibSsFHAsPGcg=";
   };
 
   build-system = [
