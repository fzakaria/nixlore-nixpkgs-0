From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] accelergy: unstable-2022-05-03 -> 2019.micro-tutorial
Date: Sun, 24 Aug 2025 22:09:48 +0000
Message-ID: <436589.patch.d5ced324188c@nixpkgs.nixlore.dev>
In-Reply-To: <436589@nixpkgs.nixlore.dev>
References: <436589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436589/commits/d5ced324188cb3fc3700a0223a8ad247aaf0461e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accelergy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/accelergy/package.nix b/pkgs/by-name/ac/accelergy/package.nix
index ccd8dfadb186..45e4732b2d4c 100644
--- a/pkgs/by-name/ac/accelergy/package.nix
+++ b/pkgs/by-name/ac/accelergy/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "accelergy";
-  version = "unstable-2022-05-03";
+  version = "2019.micro-tutorial";
   format = "pyproject";
 
   src = fetchFromGitHub {
