From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fairywren: 0-unstable-2026-11-01 -> 0-unstable-2026-11-27
Date: Sat, 28 Nov 2026 13:37:47 +0000
Message-ID: <594574.patch.8fc39a81ddd4@nixpkgs.nixlore.dev>
In-Reply-To: <594574@nixpkgs.nixlore.dev>
References: <594574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594574/commits/8fc39a81ddd4651169ac0782dd27e201f4b672f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fairywren/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index 56ce6ada2a4b..2562a7e9ef32 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -25,13 +25,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
     strictDeps = true;
 
     inherit pname;
-    version = "0-unstable-2026-11-01";
+    version = "0-unstable-2026-11-27";
 
     src = fetchFromGitLab {
       owner = "FreshDoctor";
       repo = "FairyWren-Icons";
-      rev = "bfd1885e12d39dc21ded0b154d04642e2ebb401c";
-      hash = "sha256-OFMnjVi+I/l5PmTRj810HybAMX1N3uQYqNKx18bXj74=";
+      rev = "dcdf32598224cb10d9c895a06c12b040feca1247";
+      hash = "sha256-/aRXiqFUAQ9ABuSvMyBjQqiKr6CTRwTCJy1rpl7qlAc=";
     };
 
     propagatedBuildInputs = [
