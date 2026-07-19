From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.overturemaps: remove tqdm relax
Date: Sun, 19 Jul 2026 00:19:59 +0000
Message-ID: <543365.patch.58fc18660223@nixpkgs.nixlore.dev>
In-Reply-To: <543365@nixpkgs.nixlore.dev>
References: <543365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543365/commits/58fc18660223a8c17c68c783100ddfb4f2f52bda
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overturemaps/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ov/overturemaps/package.nix b/pkgs/by-name/ov/overturemaps/package.nix
index daf16136201d..1e6f0daa5572 100644
--- a/pkgs/by-name/ov/overturemaps/package.nix
+++ b/pkgs/by-name/ov/overturemaps/package.nix
@@ -30,9 +30,6 @@ python3Packages.buildPythonPackage (finalAttrs: {
     tqdm
   ];
 
-  # Drop once tqdm 4.67.3 reaches master
-  pythonRelaxDeps = [ "tqdm" ];
-
   pythonImportsCheck = [ "overturemaps" ];
 
   preCheck = ''
