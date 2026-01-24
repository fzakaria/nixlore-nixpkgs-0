From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.compit-inext-api: 0.3.4 -> 0.5.0
Date: Sat, 24 Jan 2026 08:42:26 +0000
Message-ID: <483298.patch.183ba0135340@nixpkgs.nixlore.dev>
In-Reply-To: <483298@nixpkgs.nixlore.dev>
References: <483298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483298/commits/183ba01353407b1d71bad11045bf1b098ccd52dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/compit-inext-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/compit-inext-api/default.nix b/pkgs/development/python-modules/compit-inext-api/default.nix
index 7e916a839432..a31b22f51419 100644
--- a/pkgs/development/python-modules/compit-inext-api/default.nix
+++ b/pkgs/development/python-modules/compit-inext-api/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "compit-inext-api";
-  version = "0.3.4";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Przemko92";
     repo = "compit-inext-api";
     tag = version;
-    hash = "sha256-J3V7ahETbCTJW/6jYvF9BbuIffVvbMH329nO1bmVKEw=";
+    hash = "sha256-DlNkDfV3fp/7DetiIDx3yi8SfJHV4sFIMHEam5rcYrg=";
   };
 
   build-system = [ setuptools ];
