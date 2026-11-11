From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-compliance: 1.15.1 -> 1.16.0
Date: Wed, 11 Nov 2026 22:00:16 +0000
Message-ID: <586928.patch.d328fe5cac0c@nixpkgs.nixlore.dev>
In-Reply-To: <586928@nixpkgs.nixlore.dev>
References: <586928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586928/commits/d328fe5cac0cf13155cbdadab51e5da5dcca83c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-compliance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraform-compliance/package.nix b/pkgs/by-name/te/terraform-compliance/package.nix
index ae4737f2c733..7688ee53d0b7 100644
--- a/pkgs/by-name/te/terraform-compliance/package.nix
+++ b/pkgs/by-name/te/terraform-compliance/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "terraform-compliance";
-  version = "1.15.1";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "terraform-compliance";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-saDpAek0QJy0YxGUPw8A5hLa0fmH5uX0FezcfEKkikI=";
+    hash = "sha256-QpRWRQ2BsJEwdQ+8i1NyvpGF8zx/PrzVdGV+ZWR50pU=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
