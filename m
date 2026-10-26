From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvitop: 1.7.1 -> 1.7.2
Date: Mon, 26 Oct 2026 12:32:55 +0000
Message-ID: <579203.patch.93bd7c523011@nixpkgs.nixlore.dev>
In-Reply-To: <579203@nixpkgs.nixlore.dev>
References: <579203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579203/commits/93bd7c5230111b6e7fd41f40810b53828414d560
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XuehaiPan/nvitop/compare/v1.7.1...v1.7.2

Changelog: https://github.com/XuehaiPan/nvitop/releases/tag/v1.7.2
---
 pkgs/by-name/nv/nvitop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nvitop/package.nix b/pkgs/by-name/nv/nvitop/package.nix
index dffe1be4a05a..375fb4016030 100644
--- a/pkgs/by-name/nv/nvitop/package.nix
+++ b/pkgs/by-name/nv/nvitop/package.nix
@@ -7,7 +7,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nvitop";
-  version = "1.7.1";
+  version = "1.7.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "XuehaiPan";
     repo = "nvitop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x6ONS9tGzRa+z2djZ17w14lyyluuTMam75TwujHrH1E=";
+    hash = "sha256-Lwtp9VLLk+7hz9o3RBpKhdazacxsWBqkv30k7Fwxdoo=";
   };
 
   build-system = with python3Packages; [ setuptools ];
