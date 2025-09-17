From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] snapcraft: add `catkin-pkg` to `pythonRelaxDeps`
Date: Wed, 17 Sep 2025 00:12:12 +0000
Message-ID: <443606.patch.eaa19d3ea883@nixpkgs.nixlore.dev>
In-Reply-To: <443606@nixpkgs.nixlore.dev>
References: <443606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443606/commits/eaa19d3ea883ffe9e309745f4896de029cef01a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapcraft/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
index c2f088fa6d3b..81028a729e5d 100644
--- a/pkgs/by-name/sn/snapcraft/package.nix
+++ b/pkgs/by-name/sn/snapcraft/package.nix
@@ -113,6 +113,7 @@ python312Packages.buildPythonApplication rec {
   build-system = with python312Packages; [ setuptools-scm ];
 
   pythonRelaxDeps = [
+    "catkin-pkg"
     "click"
     "craft-parts"
     "craft-providers"
