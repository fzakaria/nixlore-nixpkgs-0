From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.intake: 2.0.9 -> 2.1.0a2
Date: Sat, 20 Jun 2026 05:22:24 +0000
Message-ID: <533505.patch.8cc0168240d2@nixpkgs.nixlore.dev>
In-Reply-To: <533505@nixpkgs.nixlore.dev>
References: <533505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533505/commits/8cc0168240d2b05cb40954f079ed3d618340cc23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/intake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/intake/default.nix b/pkgs/development/python-modules/intake/default.nix
index 59e9d6699785..b34ac35f8caa 100644
--- a/pkgs/development/python-modules/intake/default.nix
+++ b/pkgs/development/python-modules/intake/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "intake";
-  version = "2.0.9";
+  version = "2.1.0a2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intake";
     repo = "intake";
     tag = version;
-    hash = "sha256-DiALGrJP4vLWygzZprjYCFM+TYtMS7NVM3+MTyjzcs0=";
+    hash = "sha256-kMsBjZei2NpIc5axaS+Aj5hCqTZWWFVC03hWMzW1x6o=";
   };
 
   nativeBuildInputs = [
