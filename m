From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-unwrapped: 1.160.0 -> 1.161.0
Date: Fri, 18 Sep 2026 19:34:52 +0000
Message-ID: <564696.patch.1781d6242b45@nixpkgs.nixlore.dev>
In-Reply-To: <564696@nixpkgs.nixlore.dev>
References: <564696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564696/commits/1781d6242b45dd5f5dd61efc1017be0b01b3f071
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/synapse/blob/release-v1.161/CHANGES.md
Full changelog: https://github.com/element-hq/synapse/compare/v1.160.0...v1.161.0

(cherry picked from commit c1a7daafa856d3e688b196333f13fb705facbeb4)
---
 pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
index b839ad5de1b5..713d411fcc93 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
@@ -14,19 +14,19 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.160.0";
+  version = "1.161.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "synapse";
     rev = "v${version}";
-    hash = "sha256-sf7YS3AKPnhQySGZD1uvHvpVdUWIV/hrzBLvmbvS3bA=";
+    hash = "sha256-gtTgILfGLYL0ASNz6m8MJhAidQ7kTGqdiMNP6R8bH5Q=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-154xfJLCCcPbjxknbm5HanJyMGnAJCTZKH8BYvMCvpo=";
+    hash = "sha256-PHaFsLVUpeMSgHMg05blJUNgycDLbZUiZkWSPjDT1CM=";
   };
 
   build-system =
