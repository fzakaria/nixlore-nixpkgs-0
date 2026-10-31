From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit: 369 -> 370
Date: Sat, 31 Oct 2026 04:18:18 +0000
Message-ID: <581260.patch.f644d12ca2e1@nixpkgs.nixlore.dev>
In-Reply-To: <581260@nixpkgs.nixlore.dev>
References: <581260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581260/commits/f644d12ca2e1c62e8590a6c140ab78da3b450bbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index e337d0492a7f..0c9fe7ca1499 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -47,13 +47,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit";
-  version = "369";
+  version = "370";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit";
     tag = finalAttrs.version;
-    hash = "sha256-r0nDLUJzGwf8oObCHfC9xGlYwq0mbKuPlPtCTWDP+LE=";
+    hash = "sha256-OdJcFiybTrJzdwQLqnqp3wwMSLF499UTKNk3n1QVnY0=";
     fetchSubmodules = true;
   };
 
