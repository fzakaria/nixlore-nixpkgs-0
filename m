From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-compliance: 1.16.0 -> 1.17.2
Date: Tue, 24 Nov 2026 07:57:50 +0000
Message-ID: <592466.patch.bb670ca8d221@nixpkgs.nixlore.dev>
In-Reply-To: <592466@nixpkgs.nixlore.dev>
References: <592466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592466/commits/bb670ca8d2213b1ef8ac9dd18d20af61e573c696
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraform-compliance/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/terraform-compliance/package.nix b/pkgs/by-name/te/terraform-compliance/package.nix
index 7688ee53d0b7..cdd708f50acd 100644
--- a/pkgs/by-name/te/terraform-compliance/package.nix
+++ b/pkgs/by-name/te/terraform-compliance/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "terraform-compliance";
-  version = "1.16.0";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "terraform-compliance";
     repo = "cli";
     tag = finalAttrs.version;
-    hash = "sha256-QpRWRQ2BsJEwdQ+8i1NyvpGF8zx/PrzVdGV+ZWR50pU=";
+    hash = "sha256-WJ8uCV3KBDVOVOB0io+urIOzuSeYA604Es1N6kJmnW8=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
