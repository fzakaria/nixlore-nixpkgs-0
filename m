From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bmaptool: use modern dependencies attribute
Date: Wed, 13 Aug 2025 14:07:07 +0000
Message-ID: <433408.patch.f660eef70be8@nixpkgs.nixlore.dev>
In-Reply-To: <433408@nixpkgs.nixlore.dev>
References: <433408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433408/commits/f660eef70be85eda098937f5409b062e0613037d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmaptool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bm/bmaptool/package.nix b/pkgs/by-name/bm/bmaptool/package.nix
index 4677a64c4d0a..16eaaffaffcd 100644
--- a/pkgs/by-name/bm/bmaptool/package.nix
+++ b/pkgs/by-name/bm/bmaptool/package.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
     python3Packages.hatchling
   ];
 
-  propagatedBuildInputs = with python3Packages; [ six ];
+  dependencies = with python3Packages; [ six ];
 
   # tests fail only on hydra.
   doCheck = false;
