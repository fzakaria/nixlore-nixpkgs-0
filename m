From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coconut: use python313
Date: Wed, 02 Dec 2026 18:11:06 +0000
Message-ID: <596737.patch.0b925fcfdbd8@nixpkgs.nixlore.dev>
In-Reply-To: <596737@nixpkgs.nixlore.dev>
References: <596737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596737/commits/0b925fcfdbd86f6d4fdcd2cc7ac54b20d77df062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd077fc43e1e..d33a85b54e35 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1291,7 +1291,7 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  coconut = with python312Packages; toPythonApplication coconut;
+  coconut = with python313Packages; toPythonApplication coconut;
 
   corsair = with python3Packages; toPythonApplication corsair-scan;
 
