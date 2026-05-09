From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reconplogger: 5.0.0 -> 5.0.0.dev2
Date: Sat, 09 May 2026 02:08:21 +0000
Message-ID: <518247.patch.be0ee676ab39@nixpkgs.nixlore.dev>
In-Reply-To: <518247@nixpkgs.nixlore.dev>
References: <518247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518247/commits/be0ee676ab39bb20c8e6608f37a43ba15e680114
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reconplogger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reconplogger/default.nix b/pkgs/development/python-modules/reconplogger/default.nix
index a016e303bfb8..6238ce8121c1 100644
--- a/pkgs/development/python-modules/reconplogger/default.nix
+++ b/pkgs/development/python-modules/reconplogger/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "reconplogger";
-  version = "5.0.0";
+  version = "5.0.0.dev2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omni-us";
     repo = "reconplogger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/+nPLji8iGTBpWTCR83JRfxMltMYjP62KrB+HRTQQE8=";
+    hash = "sha256-OFPyh1QXjVYJ5GVzMofQM6ekt7DoqRUQ2fsrDdxhtP8=";
   };
 
   build-system = [ setuptools ];
