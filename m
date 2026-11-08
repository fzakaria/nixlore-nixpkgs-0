From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/59] python3Packages.vina: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:23 +0000
Message-ID: <584769.patch.b82663b077be@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/b82663b077be87c4e273c7e552d5c4612aa07d88
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autodock-vina/python-bindings.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/au/autodock-vina/python-bindings.nix b/pkgs/by-name/au/autodock-vina/python-bindings.nix
index b8237ef33871..e42f7280c359 100644
--- a/pkgs/by-name/au/autodock-vina/python-bindings.nix
+++ b/pkgs/by-name/au/autodock-vina/python-bindings.nix
@@ -24,7 +24,6 @@ buildPythonPackage {
     src
     ;
   pyproject = true;
-  __structuredAttrs = true;
 
   sourceRoot = "${autodock-vina.src.name}/build/python";
 
