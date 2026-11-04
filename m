From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastflix: 6.2.1 -> 6.3.2
Date: Wed, 04 Nov 2026 22:51:26 +0000
Message-ID: <583362.patch.5f24a872a651@nixpkgs.nixlore.dev>
In-Reply-To: <583362@nixpkgs.nixlore.dev>
References: <583362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583362/commits/5f24a872a651da06fcc6092756e96b2dd084d13f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastflix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastflix/package.nix b/pkgs/by-name/fa/fastflix/package.nix
index ed1d4964603d..6e8f4952eccd 100644
--- a/pkgs/by-name/fa/fastflix/package.nix
+++ b/pkgs/by-name/fa/fastflix/package.nix
@@ -10,7 +10,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "fastflix";
-  version = "6.2.1";
+  version = "6.3.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ python3Packages.buildPythonApplication rec {
     owner = "cdgriffith";
     repo = "FastFlix";
     tag = version;
-    hash = "sha256-vlMS3Grqp6Ys1++711lwRuFC4LhcyrHtU/S3MGB4riY=";
+    hash = "sha256-VzqkuTc2Q8WwpvkttDo2u8Q7kpCGbjz7pNzjrr6Bny4=";
   };
 
   nativeBuildInputs = [
