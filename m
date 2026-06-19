From: "Martin Schaumann" <44879342+RoccoRakete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bump kde-rounded-corners to verion 0.9.0
Date: Fri, 19 Jun 2026 18:30:51 +0000
Message-ID: <533382.patch.d9c331c74cd2@nixpkgs.nixlore.dev>
In-Reply-To: <533382@nixpkgs.nixlore.dev>
References: <533382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533382/commits/d9c331c74cd299c1c45420f51129c5ac71666560
X-GitHub-Login: RoccoRakete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kde-rounded-corners/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kd/kde-rounded-corners/package.nix b/pkgs/by-name/kd/kde-rounded-corners/package.nix
index adde7bfc8e3b..a569c0ca6d9b 100644
--- a/pkgs/by-name/kd/kde-rounded-corners/package.nix
+++ b/pkgs/by-name/kd/kde-rounded-corners/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kde-rounded-corners";
-  version = "0.8.7";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "matinlotfali";
     repo = "KDE-Rounded-Corners";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ivWOMl0cveJHC6eX/QYteVi2GaRJ/2j02YlDj/Uvs1s=";
+    hash = "sha256-JZlrjVjA2OGZhWpkSYvwYpPx4tmqlMvi4cP4zM4hxFc=";
   };
 
   nativeBuildInputs = [
