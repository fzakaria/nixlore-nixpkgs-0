From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.besen: 0.3.4 -> 0.4.1
Date: Sun, 06 Sep 2026 00:45:52 +0000
Message-ID: <560372.patch.6efac447692d@nixpkgs.nixlore.dev>
In-Reply-To: <560372@nixpkgs.nixlore.dev>
References: <560372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560372/commits/6efac447692da50b0e29c72bed3c03ad05e96777
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/besen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/besen/default.nix b/pkgs/development/python-modules/besen/default.nix
index 6545379143f0..15d30ffab174 100644
--- a/pkgs/development/python-modules/besen/default.nix
+++ b/pkgs/development/python-modules/besen/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "besen";
-  version = "0.3.4";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moryoav";
     repo = "besen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-abWF9v1snIscua2PzesuxYS4IYKYrq8dSfjbnzT4P/A=";
+    hash = "sha256-Rn4afXYjb+0G2ILfwJPIQ+Vs0DLWmKPSR2OD8UfkL8I=";
   };
 
   build-system = [ setuptools ];
