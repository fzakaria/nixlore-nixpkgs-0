From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/58] python3Packages.pandas-stubs: correct license to BSD-3-Clause
Date: Sat, 26 Sep 2026 23:29:32 +0000
Message-ID: <567277.patch.3176b128ec8d@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/3176b128ec8d062affce0a4eee9c9185c2921a0d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pandas-stubs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
index 9624e836318b..9394b38c57f9 100644
--- a/pkgs/development/python-modules/pandas-stubs/default.nix
+++ b/pkgs/development/python-modules/pandas-stubs/default.nix
@@ -113,7 +113,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Type annotations for Pandas";
     homepage = "https://github.com/pandas-dev/pandas-stubs";
-    license = lib.licenses.mit;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ malo ];
   };
 })
