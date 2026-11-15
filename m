From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lg-rs232-tv: 1.3.1 -> 1.3.2
Date: Sun, 15 Nov 2026 21:31:21 +0000
Message-ID: <588762.patch.b680f8f52181@nixpkgs.nixlore.dev>
In-Reply-To: <588762@nixpkgs.nixlore.dev>
References: <588762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588762/commits/b680f8f5218157a74f0791aa47b10c438a21ff58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lg-rs232-tv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lg-rs232-tv/default.nix b/pkgs/development/python-modules/lg-rs232-tv/default.nix
index 69e8171271ab..95958197a3d1 100644
--- a/pkgs/development/python-modules/lg-rs232-tv/default.nix
+++ b/pkgs/development/python-modules/lg-rs232-tv/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lg-rs232-tv";
-  version = "1.3.1";
+  version = "1.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "lg-rs232-tv";
     tag = finalAttrs.version;
-    hash = "sha256-nvNEMrcg7qa5WDy90O7I2utsOOffx77sGR6scHKg8WY=";
+    hash = "sha256-T8xUfKqe3lRcAE8yahlYy7NEXwoCje3/06ZXaRmBJiQ=";
   };
 
   postPatch = ''
