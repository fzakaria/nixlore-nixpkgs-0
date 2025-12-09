From: "Dawid Dziurla" <dawidd0811@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] molecule: drop maintainership
Date: Tue, 09 Dec 2025 14:46:45 +0000
Message-ID: <469307.patch.69e7dad77671@nixpkgs.nixlore.dev>
In-Reply-To: <469307@nixpkgs.nixlore.dev>
References: <469307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469307/commits/69e7dad77671dcb4a4b23bf669b2b5c6ad5e2af7
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed maintainer from the Molecule package.
---
 pkgs/development/python-modules/molecule/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
index 2a3c51994852..3f6f27d26c51 100644
--- a/pkgs/development/python-modules/molecule/default.nix
+++ b/pkgs/development/python-modules/molecule/default.nix
@@ -72,7 +72,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/ansible-community/molecule";
     changelog = "https://github.com/ansible/molecule/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ dawidd6 ];
+    maintainers = [ ];
     mainProgram = "molecule";
   };
 }
