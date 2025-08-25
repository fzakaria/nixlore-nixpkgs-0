From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanguards: 0.3.1-unstable-2023-10-31 -> 0.3.1
Date: Mon, 25 Aug 2025 10:13:26 +0000
Message-ID: <436738.patch.e66020ef7ab5@nixpkgs.nixlore.dev>
In-Reply-To: <436738@nixpkgs.nixlore.dev>
References: <436738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436738/commits/e66020ef7ab5143ee1db5678c5288ca0698dd314
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanguards/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
index 6f2f77c941d5..f7e41b480920 100644
--- a/pkgs/by-name/va/vanguards/package.nix
+++ b/pkgs/by-name/va/vanguards/package.nix
@@ -5,7 +5,7 @@
 }:
 python312Packages.buildPythonApplication {
   pname = "vanguards";
-  version = "0.3.1-unstable-2023-10-31";
+  version = "0.3.1";
   pyproject = true;
 
   build-system = [ python312Packages.setuptools ];
