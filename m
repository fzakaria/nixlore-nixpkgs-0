From: =?utf-8?q?Daniel_N=C3=A4gele?= <daniel@naegele.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pferd: 3.9.4 -> 3.10.0
Date: Tue, 27 Oct 2026 14:13:19 +0000
Message-ID: <579671.patch.cec5ebdcf0e9@nixpkgs.nixlore.dev>
In-Reply-To: <579671@nixpkgs.nixlore.dev>
References: <579671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579671/commits/cec5ebdcf0e9d05a6a6ebebc46c0c5620a11a6b7
X-GitHub-Login: daniel-naegele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Garmelon/PFERD/releases/tag/v3.10.0
---
 pkgs/by-name/pf/pferd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pf/pferd/package.nix b/pkgs/by-name/pf/pferd/package.nix
index 6708d969742d..7a9a9e5dd4d5 100644
--- a/pkgs/by-name/pf/pferd/package.nix
+++ b/pkgs/by-name/pf/pferd/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pferd";
-  version = "3.9.4";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Garmelon";
     repo = "PFERD";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-nkMo3RuzqJ1ukArzB4BBjTsTAsLbxZQvhHpHiyJkves=";
+    hash = "sha256-1QdX8Syh+vNA2tzPA7/PBxrxcEgYNlOtHX9Mr/BpudA=";
   };
 
   nativeBuildInputs = with python3Packages; [
