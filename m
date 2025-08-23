From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdwatool: 1.2-unstable-2023-11-27 -> 1.2
Date: Sat, 23 Aug 2025 11:57:29 +0000
Message-ID: <436176.patch.3f1976fa6a4d@nixpkgs.nixlore.dev>
In-Reply-To: <436176@nixpkgs.nixlore.dev>
References: <436176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436176/commits/3f1976fa6a4dfa4c753c18550f182c248a4a71af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdwatool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rd/rdwatool/package.nix b/pkgs/by-name/rd/rdwatool/package.nix
index b3de73c515fb..130a0a748139 100644
--- a/pkgs/by-name/rd/rdwatool/package.nix
+++ b/pkgs/by-name/rd/rdwatool/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "rdwatool";
-  version = "1.2-unstable-2023-11-27";
+  version = "1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
