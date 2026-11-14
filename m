From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smoked-salmon: 0.22.0 -> 0.23.0
Date: Sat, 14 Nov 2026 10:44:14 +0000
Message-ID: <588067.patch.e18c9a489068@nixpkgs.nixlore.dev>
In-Reply-To: <588067@nixpkgs.nixlore.dev>
References: <588067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588067/commits/e18c9a489068466278fb32f0e9a45b60e608ba74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index 0da06fd4971c..20b951190ae2 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -19,14 +19,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "smoked-salmon";
-  version = "0.22.0";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smokin-salmon";
     repo = "smoked-salmon";
     tag = finalAttrs.version;
-    hash = "sha256-rpRcy+nsEIPuGQG8r+buI1QsXJKR/sim6ElBX6xeYhg=";
+    hash = "sha256-9kOidZ2Q2ruWlxmzw29FIyo1/cGvUhn+UPvCTVp543Q=";
   };
 
   # Upstream tends to use very narrow version constraints
