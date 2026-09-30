From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pretix.plugins.fontpack-free: 1.11.1 -> 1.11.2
Date: Wed, 30 Sep 2026 16:57:23 +0000
Message-ID: <568732.patch.49ac18c85555@nixpkgs.nixlore.dev>
In-Reply-To: <568732@nixpkgs.nixlore.dev>
References: <568732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568732/commits/49ac18c85555bd4fcd08e62c88c1ee36dfacbb16
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-fontpack-free/compare/v1.11.1...v1.11.2
---
 pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix b/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix
index 2c4b91cc706f..5e445d42015b 100644
--- a/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/fontpack-free/package.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pretix-fontpack-free";
-  version = "1.11.1";
+  version = "1.11.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pretix";
     repo = "pretix-fontpack-free";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eeU8awLf/PSsLuAOobZhXVyQ3KM7jOEIz1ZLt4eDxzQ=";
+    hash = "sha256-FXMzD1r5xegz10JbeXJDLy9oxUhAIjYknZz/y2Og4Dw=";
   };
 
   build-system = [
