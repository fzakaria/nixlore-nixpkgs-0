From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mplhep: 1.3.3 -> 1.4.0
Date: Wed, 02 Dec 2026 07:33:43 +0000
Message-ID: <596461.patch.5f8ed10364d2@nixpkgs.nixlore.dev>
In-Reply-To: <596461@nixpkgs.nixlore.dev>
References: <596461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596461/commits/5f8ed10364d26fca1d9a2eeccb681be0925cd866
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mplhep/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
index 8bcfe8f7e37b..b29bb2d95690 100644
--- a/pkgs/development/python-modules/mplhep/default.nix
+++ b/pkgs/development/python-modules/mplhep/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mplhep";
-  version = "1.3.3";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "mplhep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EiLhxkuHDxslz2HH/WIc20eYCJECXV414qnJdsUSVQY=";
+    hash = "sha256-BNd1/O/k9BM7cKxhB4BjtIu+vLh+GwqbuKhwggGwftg=";
   };
 
   build-system = [
