From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guake: 3.10 -> 3.10.1
Date: Tue, 21 Oct 2025 18:34:01 +0000
Message-ID: <454290.patch.4d18bc33da7b@nixpkgs.nixlore.dev>
In-Reply-To: <454290@nixpkgs.nixlore.dev>
References: <454290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454290/commits/4d18bc33da7b46fb2a87fa8abeab0d017cf31b58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guake/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guake/package.nix b/pkgs/by-name/gu/guake/package.nix
index 4cfdd6e23aeb..9cdb9db10983 100644
--- a/pkgs/by-name/gu/guake/package.nix
+++ b/pkgs/by-name/gu/guake/package.nix
@@ -19,7 +19,7 @@
 
 python311Packages.buildPythonApplication rec {
   pname = "guake";
-  version = "3.10";
+  version = "3.10.1";
 
   pyproject = false;
 
@@ -27,7 +27,7 @@ python311Packages.buildPythonApplication rec {
     owner = "Guake";
     repo = "guake";
     tag = version;
-    hash = "sha256-e6Bf4HDftHBxFPcw9z02CqgZhSIvt6wlLF6dnIh9fEc=";
+    hash = "sha256-TTDVJeM37SbpWucJGYoeYX9t4r1k3ldru9Cd02hBrU4=";
   };
 
   patches = [
