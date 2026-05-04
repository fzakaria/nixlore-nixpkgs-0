From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.waymax: set license
Date: Mon, 04 May 2026 13:07:18 +0000
Message-ID: <516507.patch.fa42d089ab4d@nixpkgs.nixlore.dev>
In-Reply-To: <516507@nixpkgs.nixlore.dev>
References: <516507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516507/commits/fa42d089ab4d4c08099de51303e0c0483e5ce66d
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/waymo-research/waymax/blob/main/LICENSE
---
 pkgs/development/python-modules/waymax/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
index e7f99da9afa3..3eb6f4a18278 100644
--- a/pkgs/development/python-modules/waymax/default.nix
+++ b/pkgs/development/python-modules/waymax/default.nix
@@ -72,5 +72,6 @@ buildPythonPackage {
     homepage = "https://github.com/waymo-research/waymax";
     changelog = "https://github.com/waymo-research/waymax/blob/main/CHANGELOG.md";
     maintainers = with lib.maintainers; [ samuela ];
+    license = lib.licenses.unfree;
   };
 }
