From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfibaro: 0.8.3 -> 0.8.4
Date: Sun, 18 Oct 2026 11:55:02 +0000
Message-ID: <575581.patch.c0cb334a9427@nixpkgs.nixlore.dev>
In-Reply-To: <575581@nixpkgs.nixlore.dev>
References: <575581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575581/commits/c0cb334a94279f2e98a282008e79d6e8eef2c356
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyfibaro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyfibaro/default.nix b/pkgs/development/python-modules/pyfibaro/default.nix
index 63ccef1640b7..fa51a898a5d3 100644
--- a/pkgs/development/python-modules/pyfibaro/default.nix
+++ b/pkgs/development/python-modules/pyfibaro/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyfibaro";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rappenze";
     repo = "pyfibaro";
     tag = finalAttrs.version;
-    hash = "sha256-KdlndW066TDxZpkIP0Oa3Lii0mBpwELfHtoGKiwh6GE=";
+    hash = "sha256-9BBlnro7PcalTNs1VN/9ECL77YtxvxAV67d87Mu7akY=";
   };
 
   build-system = [ setuptools ];
