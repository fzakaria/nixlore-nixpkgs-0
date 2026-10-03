From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rednotebook: 2.42 -> 2.43
Date: Sat, 03 Oct 2026 13:12:35 +0000
Message-ID: <569795.patch.012e77f38a3d@nixpkgs.nixlore.dev>
In-Reply-To: <569795@nixpkgs.nixlore.dev>
References: <569795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569795/commits/012e77f38a3d4b10e727f6935046d502f977b8c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rednotebook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rednotebook/package.nix b/pkgs/by-name/re/rednotebook/package.nix
index 00d1656a6082..ec9d57981a9d 100644
--- a/pkgs/by-name/re/rednotebook/package.nix
+++ b/pkgs/by-name/re/rednotebook/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "rednotebook";
-  version = "2.42";
+  version = "2.43";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jendrikseipp";
     repo = "rednotebook";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-4e3LvBVrhqzNja9kOZ5xJVYvwjGkKNvIuXou4YfD6w4=";
+    sha256 = "sha256-s80s5saJCNkuOGgdA7rVMLinBYOcq8h8MPR6lquOHSw=";
   };
 
   # We have not packaged tests.
