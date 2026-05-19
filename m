From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.viser: 1.0.27 -> 1.0.28
Date: Tue, 19 May 2026 06:42:09 +0000
Message-ID: <521831.patch.9ef6c956e3e1@nixpkgs.nixlore.dev>
In-Reply-To: <521831@nixpkgs.nixlore.dev>
References: <521831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521831/commits/9ef6c956e3e19b2c39247579b4db64abb218e965
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 8a24fecbd8b6..6d0655742d04 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -55,14 +55,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "viser";
-  version = "1.0.27";
+  version = "1.0.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "viser-project";
     repo = "viser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qE9V6KjniKm3vBtf5ger6UHob4go0wTaJnmYtvYqvMc=";
+    hash = "sha256-M9zLL3CGvEErcWj2V0iRIlBV+HtfhWQAK4Dd8V118h0=";
   };
 
   postPatch = ''
