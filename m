From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/52] xacro: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:56 +0000
Message-ID: <564645.patch.6f2faa9aa41b@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/6f2faa9aa41b74bf26944e59564894ff5d72ac70
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xacro/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xa/xacro/package.nix b/pkgs/by-name/xa/xacro/package.nix
index e29be57edbc5..40cc861e1e5b 100644
--- a/pkgs/by-name/xa/xacro/package.nix
+++ b/pkgs/by-name/xa/xacro/package.nix
@@ -28,7 +28,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "xacro" ];
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   meta = {
