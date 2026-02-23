From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpltoolbox: 25.10.0 -> 26.2.0
Date: Mon, 23 Feb 2026 03:22:05 +0000
Message-ID: <493206.patch.eeb42e1d48ea@nixpkgs.nixlore.dev>
In-Reply-To: <493206@nixpkgs.nixlore.dev>
References: <493206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493206/commits/eeb42e1d48eaa81e4cc5b1e7d3dfccf4dbf28f50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpltoolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpltoolbox/default.nix b/pkgs/development/python-modules/mpltoolbox/default.nix
index 502d6a2b73cf..92f41c1658d6 100644
--- a/pkgs/development/python-modules/mpltoolbox/default.nix
+++ b/pkgs/development/python-modules/mpltoolbox/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "mpltoolbox";
-  version = "25.10.0";
+  version = "26.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "mpltoolbox";
     tag = version;
-    hash = "sha256-hHx2pstLnmvgDea2f+Wyhl+U8gijlhkARsqZ31pgjCU=";
+    hash = "sha256-vEnuTE+YZ8gK+desT4Bt5kqa2TSD0UkSSHKr7Kt8Xlo=";
   };
 
   build-system = [
