From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotiling: 1.9.3 -> 1.9.4
Date: Sat, 18 Jul 2026 21:55:33 +0000
Message-ID: <543336.patch.dfbf7e488ed4@nixpkgs.nixlore.dev>
In-Reply-To: <543336@nixpkgs.nixlore.dev>
References: <543336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543336/commits/dfbf7e488ed4715e17cd2213105a5ad755732260
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotiling/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/autotiling/package.nix b/pkgs/by-name/au/autotiling/package.nix
index 5cf5011fb4e1..bdf1288a7523 100644
--- a/pkgs/by-name/au/autotiling/package.nix
+++ b/pkgs/by-name/au/autotiling/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "autotiling";
-  version = "1.9.3";
+  version = "1.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "autotiling";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-k+UiAGMB/fJiE+C737yGdyTpER1ciZrMkZezkcn/4yk=";
+    hash = "sha256-iD5ids+tmb/QFbsGa3QhfxXVCEBQZTG3ZAweOwdGfeE=";
   };
 
   build-system = [
