From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-ipmi: 0.5.8 -> 0.6.1
Date: Wed, 14 Oct 2026 05:50:03 +0000
Message-ID: <573901.patch.9eb66fe3f5ac@nixpkgs.nixlore.dev>
In-Reply-To: <573901@nixpkgs.nixlore.dev>
References: <573901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573901/commits/9eb66fe3f5ac9d650d956ea8c8736efa098611b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-ipmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipmi/default.nix b/pkgs/development/python-modules/python-ipmi/default.nix
index 549ea21dc74d..85e30a851798 100644
--- a/pkgs/development/python-modules/python-ipmi/default.nix
+++ b/pkgs/development/python-modules/python-ipmi/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "python-ipmi";
-  version = "0.5.8";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kontron";
     repo = "python-ipmi";
     tag = version;
-    hash = "sha256-9xPnLNyHKvVebRM/mIoEVzhT2EwmgJxCTztLSZrnXVc=";
+    hash = "sha256-yCMT0HRpRFoC8yv5f/VKtbRdf0JuwqJRbraLPaniTek=";
   };
 
   postPatch = ''
