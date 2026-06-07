From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mergedict: add changelog
Date: Sun, 07 Jun 2026 21:40:09 +0000
Message-ID: <529267.patch.6a7d623e7d35@nixpkgs.nixlore.dev>
In-Reply-To: <529267@nixpkgs.nixlore.dev>
References: <529267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529267/commits/6a7d623e7d35aea0e867a5c226f073da1e9ffa93
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mergedict/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mergedict/default.nix b/pkgs/development/python-modules/mergedict/default.nix
index b9aa4ba5f6ff..9d58c10b4801 100644
--- a/pkgs/development/python-modules/mergedict/default.nix
+++ b/pkgs/development/python-modules/mergedict/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python dict with a merge() method";
     homepage = "https://github.com/schettino72/mergedict";
+    changelog = "https://github.com/schettino72/mergedict/blob/${finalAttrs.version}/CHANGES";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ onny ];
   };
