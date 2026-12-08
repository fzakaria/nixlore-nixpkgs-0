From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minuspod: 2.102.25 -> 2.104.13
Date: Tue, 08 Dec 2026 15:47:35 +0000
Message-ID: <599388.patch.bc30f69a6e0c@nixpkgs.nixlore.dev>
In-Reply-To: <599388@nixpkgs.nixlore.dev>
References: <599388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599388/commits/bc30f69a6e0c5c2af2c36a875d45a3783f1d1f71
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minuspod/frontend.nix | 2 +-
 pkgs/by-name/mi/minuspod/package.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minuspod/frontend.nix b/pkgs/by-name/mi/minuspod/frontend.nix
index 2684584c71e3..6035179c01b0 100644
--- a/pkgs/by-name/mi/minuspod/frontend.nix
+++ b/pkgs/by-name/mi/minuspod/frontend.nix
@@ -14,7 +14,7 @@ buildNpmPackage {
 
   nodejs = nodejs_26;
 
-  npmDepsHash = "sha256-s0ZS1TXlIiJRyMMtLINnkQdu2zZWgB8x/N0sNdSfR8M=";
+  npmDepsHash = "sha256-xuhKAcM9VEYR1ZoNclRlXh2UBiOmJbxkG37VgO9Y5F0=";
 
   npmBuildScript = "build";
 
diff --git a/pkgs/by-name/mi/minuspod/package.nix b/pkgs/by-name/mi/minuspod/package.nix
index 3f44c5403e64..2c22e6841258 100644
--- a/pkgs/by-name/mi/minuspod/package.nix
+++ b/pkgs/by-name/mi/minuspod/package.nix
@@ -12,13 +12,13 @@
 }:
 
 let
-  version = "2.102.25";
+  version = "2.104.13";
 
   src = fetchFromGitHub {
     owner = "ttlequals0";
     repo = "MinusPod";
     tag = "v${version}";
-    hash = "sha256-5s9hVfgin7/C4TxFKhpEo3nl23xJTA4MOawkmuamQjs=";
+    hash = "sha256-Tuwua2ceyTGPIy4WQUI+Gtvmj3CAFh0hHPxq7fwN9+k=";
   };
 
   frontend = callPackage ./frontend.nix {
