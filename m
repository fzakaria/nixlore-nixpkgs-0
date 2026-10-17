From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.giturlparse: add changelog to meta
Date: Sat, 17 Oct 2026 06:47:35 +0000
Message-ID: <575147.patch.aa894749abc5@nixpkgs.nixlore.dev>
In-Reply-To: <575147@nixpkgs.nixlore.dev>
References: <575147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575147/commits/aa894749abc5a7c7970bc90b8984f6f7661d3b3c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/giturlparse/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/giturlparse/default.nix b/pkgs/development/python-modules/giturlparse/default.nix
index 5282101c59a4..8832292e5b6a 100644
--- a/pkgs/development/python-modules/giturlparse/default.nix
+++ b/pkgs/development/python-modules/giturlparse/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Parse & rewrite git urls (supports GitHub, Bitbucket, Assembla ...)";
     homepage = "https://github.com/nephila/giturlparse";
+    changelog = "https://github.com/nephila/giturlparse/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ yajo ];
   };
