From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fairywren: 0-unstable-2026-02-15 -> 0-unstable-2026-02-26
Date: Sat, 28 Feb 2026 21:11:32 +0000
Message-ID: <495310.patch.39d3e7fdc8b0@nixpkgs.nixlore.dev>
In-Reply-To: <495310@nixpkgs.nixlore.dev>
References: <495310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495310/commits/39d3e7fdc8b0840234850a8dff1350ded0951903
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fairywren/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 65418233d048..4cdb65125686 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -22,13 +22,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2026-02-15";
+    version = "0-unstable-2026-02-26";
 
     src = fetchFromGitLab {
       owner = "aiyahm";
       repo = "FairyWren-Icons";
-      rev = "2bfc2dc20a6bf4d763cdd6633b6dcfa826903756";
-      hash = "sha256-9e7BNDcr4/lW0zwhkz1aUZbI3lzaVs5elF6WGXSDO4g=";
+      rev = "fcffa4ea729bd046836d7b5430d112663eee36f5";
+      hash = "sha256-3hAd0Z4f9Gbo+dFv3Ci3j3RRAwVdNobFlD0WtD+Z8gw=";
     };
 
     propagatedBuildInputs = [
