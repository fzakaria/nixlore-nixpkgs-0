From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-floss: 3.1.1 -> 3.2.0
Date: Wed, 28 Oct 2026 05:33:24 +0000
Message-ID: <579933.patch.03594ecd4115@nixpkgs.nixlore.dev>
In-Reply-To: <579933@nixpkgs.nixlore.dev>
References: <579933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579933/commits/03594ecd411569d10d0712633cae3cbf19dd5940
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare-floss/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flare-floss/package.nix b/pkgs/by-name/fl/flare-floss/package.nix
index 45ffb81811ec..a1657eecfe7e 100644
--- a/pkgs/by-name/fl/flare-floss/package.nix
+++ b/pkgs/by-name/fl/flare-floss/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonPackage rec {
   pname = "flare-floss";
-  version = "3.1.1";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonPackage rec {
     repo = "flare-floss";
     tag = "v${version}";
     fetchSubmodules = true; # for tests
-    hash = "sha256-ciyF1Pt5KdUsmpTgvfgE81hhTHBM5zMBcZpom99R5GY=";
+    hash = "sha256-dALBRDstVqPZZK/TjDXO4w6q3E9EfCpSoTPes0don7s=";
   };
 
   postPatch = ''
