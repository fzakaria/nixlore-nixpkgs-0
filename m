From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lastversion: 3.6.12 -> 3.6.13
Date: Wed, 12 Aug 2026 00:52:03 +0000
Message-ID: <551696.patch.942d0a3c3f05@nixpkgs.nixlore.dev>
In-Reply-To: <551696@nixpkgs.nixlore.dev>
References: <551696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551696/commits/942d0a3c3f05c5961738a83b78aa5299634a29dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lastversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index a9ef78b10c47..2e8f5b631e82 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "lastversion";
-  version = "3.6.12";
+  version = "3.6.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
     tag = "v${version}";
-    hash = "sha256-5losSZnAW16KznXKtH+hy8Ii6j/B5tMOSQFx6Sv3DT0=";
+    hash = "sha256-KP4S1f6FXVhyFoiH5t/i+FUBMxy/BPCDWmo+AMn4qok=";
   };
 
   build-system = [ setuptools ];
