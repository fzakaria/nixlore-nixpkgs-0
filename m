From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "python3Packages.hatchling: 1.31.0 -> 1.32.0"
Date: Sat, 24 Oct 2026 19:25:50 +0000
Message-ID: <578452.patch.c5c5060ea696@nixpkgs.nixlore.dev>
In-Reply-To: <578452@nixpkgs.nixlore.dev>
References: <578452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578452/commits/c5c5060ea6965db12a9fadebb1da906c6df5ef2c
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit cd1c8ff298246911f18367f0cc6ab3117f94b0b3.

The reversion was to avoid problems that were already resolved in
b9cba33d74a9 (python3Packages.hatchling: 1.31.0 -> 1.32.0, 2026-08-20).
---
 pkgs/development/python-modules/hatchling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 6b92181d680d..217361b822d3 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatchling";
-  version = "1.31.0";
+  version = "1.32.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-a0itQGikgu1yObOoIVvFW0eq0zRdWN/JTlU8XS1GIRs=";
+    hash = "sha256-C9veSlKwbDfj7KOV+Fp2K/DvBv43T9iuQp3GvhAjD18=";
   };
 
   # listed in backend/pyproject.toml
