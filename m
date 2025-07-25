From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvitop: 1.5.1 -> 1.5.2
Date: Fri, 25 Jul 2025 09:42:09 +0000
Message-ID: <428272.patch.813fabe8da92@nixpkgs.nixlore.dev>
In-Reply-To: <428272@nixpkgs.nixlore.dev>
References: <428272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428272/commits/813fabe8da923565066ea5b04f8f8869c4c32b4f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XuehaiPan/nvitop/compare/refs/tags/v1.5.1...refs/tags/v1.5.2

Changelog: https://github.com/XuehaiPan/nvitop/releases/tag/v1.5.2
---
 pkgs/by-name/nv/nvitop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvitop/package.nix b/pkgs/by-name/nv/nvitop/package.nix
index 1f92222f31e7..d5d6bc310a66 100644
--- a/pkgs/by-name/nv/nvitop/package.nix
+++ b/pkgs/by-name/nv/nvitop/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "nvitop";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XuehaiPan";
     repo = "nvitop";
     tag = "v${version}";
-    hash = "sha256-FQbY9j6eJtupBiYTSCEJHAAlpDltb6U5hgWet42AKho=";
+    hash = "sha256-kUlKb5L8dzT4ESi0rO2v0kQILjnVy+zcoePwqckyfbk=";
   };
 
   build-system = with python3Packages; [ setuptools ];
