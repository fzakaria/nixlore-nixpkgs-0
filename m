From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hankel: fix changelog
Date: Fri, 01 May 2026 18:41:35 +0000
Message-ID: <515571.patch.1753398017f0@nixpkgs.nixlore.dev>
In-Reply-To: <515571@nixpkgs.nixlore.dev>
References: <515571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515571/commits/1753398017f0b0ac83a701112bd5f3409a624594
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hankel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hankel/default.nix b/pkgs/development/python-modules/hankel/default.nix
index af08be4e4345..6ee390867b32 100644
--- a/pkgs/development/python-modules/hankel/default.nix
+++ b/pkgs/development/python-modules/hankel/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Implementation of Ogata's (2005) method for Hankel transforms";
     homepage = "https://github.com/steven-murray/hankel";
-    changelog = "https://github.com/steven-murray/hankel/v${finalAttrs.version}/CHANGELOG.rst";
+    changelog = "https://github.com/steven-murray/hankel/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
