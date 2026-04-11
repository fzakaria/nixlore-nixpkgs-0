From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fairywren: 0-unstable-2026-04-02 -> 0-unstable-2026-04-08
Date: Sat, 11 Apr 2026 22:14:39 +0000
Message-ID: <509102.patch.ab1a9b9f1ff0@nixpkgs.nixlore.dev>
In-Reply-To: <509102@nixpkgs.nixlore.dev>
References: <509102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509102/commits/ab1a9b9f1ff07e29fde3a5a2630b2457561ba33f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fairywren/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/fairywren/package.nix b/pkgs/by-name/fa/fairywren/package.nix
index f47b511a9c3d..93e3785de22b 100644
--- a/pkgs/by-name/fa/fairywren/package.nix
+++ b/pkgs/by-name/fa/fairywren/package.nix
@@ -22,13 +22,13 @@ lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants
   stdenvNoCC.mkDerivation
   {
     inherit pname;
-    version = "0-unstable-2026-04-02";
+    version = "0-unstable-2026-04-08";
 
     src = fetchFromGitLab {
       owner = "aiyahm";
       repo = "FairyWren-Icons";
-      rev = "515fa1a65a368fcfea9a9e9954809560d4464366";
-      hash = "sha256-cu0aEIUAK4QGY5V3wWbMkweVugJ8Z99ahbla/Cdl9kM=";
+      rev = "428ee2eef9f607021406376f55bfc6cf4054caf1";
+      hash = "sha256-XEuchaxh9h7hNpS2wjmytutcgroohdgsh7f1x5hrDKg=";
     };
 
     propagatedBuildInputs = [
