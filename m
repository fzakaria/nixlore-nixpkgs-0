From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpltoolbox: 25.05.0 -> 25.10.0
Date: Sat, 11 Oct 2025 13:27:37 +0000
Message-ID: <450996.patch.f26026300a89@nixpkgs.nixlore.dev>
In-Reply-To: <450996@nixpkgs.nixlore.dev>
References: <450996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450996/commits/f26026300a890ba7584f80971ea60e00ff6d5dea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpltoolbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpltoolbox/default.nix b/pkgs/development/python-modules/mpltoolbox/default.nix
index 991dc38df82b..502d6a2b73cf 100644
--- a/pkgs/development/python-modules/mpltoolbox/default.nix
+++ b/pkgs/development/python-modules/mpltoolbox/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "mpltoolbox";
-  version = "25.05.0";
+  version = "25.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scipp";
     repo = "mpltoolbox";
     tag = version;
-    hash = "sha256-XDfCzkn/Mr0Rca+Ku/mDSneqSfMHS9i/XUP8vVLSKMQ=";
+    hash = "sha256-hHx2pstLnmvgDea2f+Wyhl+U8gijlhkARsqZ31pgjCU=";
   };
 
   build-system = [
