From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imgp: 2.9 -> 3.0
Date: Mon, 17 Aug 2026 22:19:14 +0000
Message-ID: <553732.patch.5965b5015521@nixpkgs.nixlore.dev>
In-Reply-To: <553732@nixpkgs.nixlore.dev>
References: <553732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553732/commits/5965b5015521aec4d71b41139192fb45ea797219
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgp/package.nix b/pkgs/by-name/im/imgp/package.nix
index 0566de2fbad6..6a8e50010a5e 100644
--- a/pkgs/by-name/im/imgp/package.nix
+++ b/pkgs/by-name/im/imgp/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "imgp";
-  version = "2.9";
+  version = "3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "imgp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yQ2BzOBn6Bl9ieZkREKsj1zLnoPcf0hZhZ90Za5kiKA=";
+    hash = "sha256-CmpF4vIu7tXSnMTl/cBq/L4SHinT/ytO2OUjdjrFQRU=";
   };
 
   build-system = [ python3Packages.setuptools ];
