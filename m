From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coverage-reporter: 0.6.17 -> 0.6.18
Date: Fri, 14 Aug 2026 01:22:52 +0000
Message-ID: <552493.patch.feee36420db8@nixpkgs.nixlore.dev>
In-Reply-To: <552493@nixpkgs.nixlore.dev>
References: <552493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552493/commits/feee36420db80cea6dce8f57cfadd1c23cac6de2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coverage-reporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
index 7323f06b1403..97385b3e7d1f 100644
--- a/pkgs/by-name/co/coverage-reporter/package.nix
+++ b/pkgs/by-name/co/coverage-reporter/package.nix
@@ -7,13 +7,13 @@
 }:
 crystal_1_17.buildCrystalPackage rec {
   pname = "coverage-reporter";
-  version = "0.6.17";
+  version = "0.6.18";
 
   src = fetchFromGitHub {
     owner = "coverallsapp";
     repo = "coverage-reporter";
     tag = "v${version}";
-    hash = "sha256-wbxPjNAUubbL9TJnyqR7aYkMmADkIuD2PF00xI2wa84=";
+    hash = "sha256-X/BD3w7c7xxeozYJ41K26X3gSgFaSnM+ocoTuM44ncE=";
   };
 
   shardsFile = ./shards.nix;
