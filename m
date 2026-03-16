From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.pysqueezebox: 0.13.0 -> 0.14.0
Date: Mon, 16 Mar 2026 21:57:34 +0000
Message-ID: <500528.patch.2c84689a9fff@nixpkgs.nixlore.dev>
In-Reply-To: <500528@nixpkgs.nixlore.dev>
References: <500528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500528/commits/2c84689a9ffff33234889fb5d33e0f7a1eda8910
X-GitHub-Login: xesxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysqueezebox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
index 80e02eb3d5b8..bb35803e25cb 100644
--- a/pkgs/development/python-modules/pysqueezebox/default.nix
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pysqueezebox";
-  version = "0.13.0";
+  version = "0.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "pysqueezebox";
     tag = "v${version}";
-    hash = "sha256-1kkvqmmO197IjIcUlnmnKoeOq+0njbrgwogDU+ivIqw=";
+    hash = "sha256-aJKUgFTAfBZzzhtzklzOCgknk4Yk2i8YPqeVR6/444Q=";
   };
 
   build-system = [ setuptools ];
