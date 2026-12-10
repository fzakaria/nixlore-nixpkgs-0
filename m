From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/33] python3Packages.pycodec2: remove myself from maintainership
Date: Thu, 10 Dec 2026 06:41:58 +0000
Message-ID: <600188.patch.67b286edc9ef@nixpkgs.nixlore.dev>
In-Reply-To: <600188@nixpkgs.nixlore.dev>
References: <600188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600188/commits/67b286edc9ef12c438efa462dc6e3fb2e8aaa256
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc710f5373e68df86e40e686d51fbc3bd71484e0)
---
 pkgs/development/python-modules/pycodec2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pycodec2/default.nix b/pkgs/development/python-modules/pycodec2/default.nix
index 29541a74144d..f607a222c198 100644
--- a/pkgs/development/python-modules/pycodec2/default.nix
+++ b/pkgs/development/python-modules/pycodec2/default.nix
@@ -62,6 +62,6 @@ buildPythonPackage (finalAttrs: {
     description = "Python's interface to codec 2";
     homepage = "https://github.com/gregorias/pycodec2";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
   };
 })
