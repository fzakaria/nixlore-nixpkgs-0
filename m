From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashid: 3.1.4-unstable-2015-03-17 -> 3.1.4
Date: Sat, 23 Aug 2025 07:21:59 +0000
Message-ID: <436100.patch.75015efcd202@nixpkgs.nixlore.dev>
In-Reply-To: <436100@nixpkgs.nixlore.dev>
References: <436100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436100/commits/75015efcd20225dd9f2548459f39ff5c359ad7c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hashid/package.nix b/pkgs/by-name/ha/hashid/package.nix
index 7aa8ff7e69f6..42f3d4241029 100644
--- a/pkgs/by-name/ha/hashid/package.nix
+++ b/pkgs/by-name/ha/hashid/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "hashid";
-  version = "3.1.4-unstable-2015-03-17";
+  version = "3.1.4";
   format = "pyproject";
 
   src = fetchFromGitHub {
