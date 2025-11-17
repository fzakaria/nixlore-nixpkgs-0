From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pricehist: 1.4.7 -> 1.4.14
Date: Mon, 17 Nov 2025 23:45:14 +0000
Message-ID: <462731.patch.b301ef30d6e4@nixpkgs.nixlore.dev>
In-Reply-To: <462731@nixpkgs.nixlore.dev>
References: <462731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462731/commits/b301ef30d6e4de9b40c1c49f21532fbf9182e864
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pricehist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pricehist/package.nix b/pkgs/by-name/pr/pricehist/package.nix
index ef8cd9ca5d7e..314a7ebf2103 100644
--- a/pkgs/by-name/pr/pricehist/package.nix
+++ b/pkgs/by-name/pr/pricehist/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pricehist";
-  version = "1.4.7";
+  version = "1.4.14";
   format = "pyproject";
 
   src = fetchFromGitLab {
     owner = "chrisberkhout";
     repo = "pricehist";
     tag = version;
-    hash = "sha256-SBRJxNnA+nOxO6h97WZZHwhxoXeNtb5+rDayn4Hw6so=";
+    hash = "sha256-BnyoSYVjs2odnOzSpvgMF860PDkz7tPNnM0s3Fep5G0=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
