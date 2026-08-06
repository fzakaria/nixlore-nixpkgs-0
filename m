From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clip: fix version scheme
Date: Thu, 06 Aug 2026 22:23:55 +0000
Message-ID: <550017.patch.9f24d55246ce@nixpkgs.nixlore.dev>
In-Reply-To: <550017@nixpkgs.nixlore.dev>
References: <550017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550017/commits/9f24d55246ce5675645e200778b0b208a8889ea0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix
index b22a461bd5e7..c1051a15b140 100644
--- a/pkgs/development/python-modules/clip/default.nix
+++ b/pkgs/development/python-modules/clip/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "clip";
-  version = "unstable-2022-11-17";
+  version = "1.0-unstable-2022-07-27";
   pyproject = true;
 
   __structuredAttrs = true;
