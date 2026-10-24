From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] lxd-image-server: add changelog to meta
Date: Sat, 24 Oct 2026 10:06:58 +0000
Message-ID: <578250.patch.88ea6398b0b8@nixpkgs.nixlore.dev>
In-Reply-To: <578250@nixpkgs.nixlore.dev>
References: <578250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578250/commits/88ea6398b0b8491c97857908f96c8c882332e019
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxd-image-server/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxd-image-server/package.nix b/pkgs/by-name/lx/lxd-image-server/package.nix
index 8a65ad018751..3a7503521fcb 100644
--- a/pkgs/by-name/lx/lxd-image-server/package.nix
+++ b/pkgs/by-name/lx/lxd-image-server/package.nix
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Avature";
     repo = "lxd-image-server";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     sha256 = "yx8aUmMfSzyWaM6M7+WcL6ouuWwOpqLzODWSdNgwCwo=";
   };
 
@@ -56,6 +56,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "Creates and manages a simplestreams lxd image server on top of nginx";
     homepage = "https://github.com/Avature/lxd-image-server";
+    changelog = "https://github.com/Avature/lxd-image-server/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ mkg20001 ];
