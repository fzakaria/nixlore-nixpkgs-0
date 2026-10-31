From: "solarfire" <xatra169@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hatchling: 1.32.0 -> 1.33.0
Date: Sat, 31 Oct 2026 23:29:31 +0000
Message-ID: <581584.patch.0bf6a599165b@nixpkgs.nixlore.dev>
In-Reply-To: <581584@nixpkgs.nixlore.dev>
References: <581584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581584/commits/0bf6a599165ba280931d9d064838e9222b5f5aac
X-GitHub-Login: Xatra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hatchling/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
index 217361b822d3..927e88e99024 100644
--- a/pkgs/development/python-modules/hatchling/default.nix
+++ b/pkgs/development/python-modules/hatchling/default.nix
@@ -20,12 +20,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hatchling";
-  version = "1.32.0";
+  version = "1.33.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-C9veSlKwbDfj7KOV+Fp2K/DvBv43T9iuQp3GvhAjD18=";
+    hash = "sha256-TEIr1NVU/P9d5bc+lZb4XkHp+X9+VT2PdZXssxpie+8=";
   };
 
   # listed in backend/pyproject.toml
