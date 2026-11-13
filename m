From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/34] python3Packages.dask-image: fix license
Date: Fri, 13 Nov 2026 11:31:58 +0000
Message-ID: <587622.patch.11bdf20aaf7a@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/11bdf20aaf7aba701f047c019677afeebac367e3
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/dask-image/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dask-image/default.nix b/pkgs/development/python-modules/dask-image/default.nix
index 4f6cec9b9fb2..c3c7aeb81699 100644
--- a/pkgs/development/python-modules/dask-image/default.nix
+++ b/pkgs/development/python-modules/dask-image/default.nix
@@ -76,7 +76,7 @@ buildPythonPackage (finalAttrs: {
     description = "Distributed image processing";
     homepage = "https://github.com/dask/dask-image";
     changelog = "https://github.com/dask/dask-image/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
 })
