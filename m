From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] high-tide: 1.1.0 -> 1.2.0
Date: Sun, 25 Jan 2026 07:40:12 +0000
Message-ID: <483576.patch.dcc5e27e7ab1@nixpkgs.nixlore.dev>
In-Reply-To: <483576@nixpkgs.nixlore.dev>
References: <483576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483576/commits/dcc5e27e7ab13d6ad73243288e7563b0adb72199
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/high-tide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/high-tide/package.nix b/pkgs/by-name/hi/high-tide/package.nix
index ac3b3d85f244..dcbe1acb8395 100644
--- a/pkgs/by-name/hi/high-tide/package.nix
+++ b/pkgs/by-name/hi/high-tide/package.nix
@@ -20,14 +20,14 @@
 
 python313Packages.buildPythonApplication rec {
   pname = "high-tide";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Nokse22";
     repo = "high-tide";
     tag = "v${version}";
-    hash = "sha256-AHdv2eazUnxgw5D4SlIzWm/wnC26zedwiAGT0OzjdZs=";
+    hash = "sha256-KaUI0Sa2sYrwv6v8kVbBwaTLaeY/B6tnDMJNNGazn9M=";
   };
 
   nativeBuildInputs = [
