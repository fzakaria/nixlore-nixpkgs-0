From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] python3Packages.aiohttp-utils: fix changelog
Date: Sun, 03 May 2026 09:51:05 +0000
Message-ID: <516067.patch.eae6d0b8034f@nixpkgs.nixlore.dev>
In-Reply-To: <516067@nixpkgs.nixlore.dev>
References: <516067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516067/commits/eae6d0b8034ff66bbf821d5699d12c43ed99aba0
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

original URL didn't point at anything
---
 pkgs/development/python-modules/aiohttp-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aiohttp-utils/default.nix b/pkgs/development/python-modules/aiohttp-utils/default.nix
index bfa03709b7a4..dad9c4bbec78 100644
--- a/pkgs/development/python-modules/aiohttp-utils/default.nix
+++ b/pkgs/development/python-modules/aiohttp-utils/default.nix
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Handy utilities for building aiohttp.web applications";
     homepage = "https://github.com/sloria/aiohttp-utils";
-    changelog = "https://github.com/sloria/aiohttp-utils/tags/${finalAttrs.src.tag}";
+    changelog = "https://github.com/sloria/aiohttp-utils/blob/${finalAttrs.src.rev}/CHANGELOG.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
