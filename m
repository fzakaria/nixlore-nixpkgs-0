From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouser: 3.7.3 -> 3.7.4
Date: Mon, 07 Dec 2026 23:37:42 +0000
Message-ID: <599004.patch.0d1b71702bf9@nixpkgs.nixlore.dev>
In-Reply-To: <599004@nixpkgs.nixlore.dev>
References: <599004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599004/commits/0d1b71702bf96a1a6d90199980d95c22c083e380
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mouser/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mouser/package.nix b/pkgs/by-name/mo/mouser/package.nix
index dc41cf75f2da..c8fa9f37fa47 100644
--- a/pkgs/by-name/mo/mouser/package.nix
+++ b/pkgs/by-name/mo/mouser/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mouser";
-  version = "3.7.3";
+  version = "3.7.4";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "TomBadash";
     repo = "Mouser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eAbaT9Q/dwmd++CXLjnWso8s7FGYKvbm+ja9MmRGq7A=";
+    hash = "sha256-3ZbUYzqBHMvS4+2RvwRH4RqHKucwKLP2f954WaZAYGc=";
   };
 
   nativeBuildInputs = [
