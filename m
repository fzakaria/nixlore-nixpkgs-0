From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.webencodings: fix meta.homepage URL
Date: Fri, 19 Jun 2026 12:51:27 +0000
Message-ID: <533286.patch.cf3cfdfa0263@nixpkgs.nixlore.dev>
In-Reply-To: <533286@nixpkgs.nixlore.dev>
References: <533286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533286/commits/cf3cfdfa02638d8abddee4d1f2f876fac1fd9019
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webencodings/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/webencodings/default.nix b/pkgs/development/python-modules/webencodings/default.nix
index c791522fca02..17dfcd2c9db2 100644
--- a/pkgs/development/python-modules/webencodings/default.nix
+++ b/pkgs/development/python-modules/webencodings/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Character encoding aliases for legacy web content";
-    homepage = "https://github.com/SimonSapin/python-webencodings";
+    homepage = "https://github.com/gsnedders/python-webencodings";
     license = lib.licenses.bsd3;
   };
 })
