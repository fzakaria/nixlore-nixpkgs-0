From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.diff-cover: 10.6.0 -> 11.0.0
Date: Tue, 03 Nov 2026 04:37:26 +0000
Message-ID: <582544.patch.2be10ec7bec3@nixpkgs.nixlore.dev>
In-Reply-To: <582544@nixpkgs.nixlore.dev>
References: <582544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582544/commits/2be10ec7bec3bf4886effbe0b61bd61c983804a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/diff-cover/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/diff-cover/default.nix b/pkgs/development/python-modules/diff-cover/default.nix
index 4036736c47e8..34487d12e858 100644
--- a/pkgs/development/python-modules/diff-cover/default.nix
+++ b/pkgs/development/python-modules/diff-cover/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "diff-cover";
-  version = "10.6.0";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "diff_cover";
     inherit version;
-    hash = "sha256-jRGU37U39wSArJfJxF3UByHPTDJsmQP76ZfbZ6TbYZU=";
+    hash = "sha256-VFAkfMiFrAwlLw16TPkWCPRUN3xviOV5vJ6tQQr1DDY=";
   };
 
   build-system = [ hatchling ];
