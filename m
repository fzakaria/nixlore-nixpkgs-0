From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lufus: 1.0.0b1.1 -> 1.0.0-stable-testing
Date: Fri, 08 May 2026 13:06:10 +0000
Message-ID: <518053.patch.1e3bd368e2a7@nixpkgs.nixlore.dev>
In-Reply-To: <518053@nixpkgs.nixlore.dev>
References: <518053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518053/commits/1e3bd368e2a7bd072ed6afa69d26682d49b33fbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lufus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lufus/package.nix b/pkgs/by-name/lu/lufus/package.nix
index de064128430f..35e35555b9e3 100644
--- a/pkgs/by-name/lu/lufus/package.nix
+++ b/pkgs/by-name/lu/lufus/package.nix
@@ -8,13 +8,13 @@
 }:
 python313Packages.buildPythonApplication (finalAttrs: {
   pname = "lufus";
-  version = "1.0.0b1.1";
+  version = "1.0.0-stable-testing";
 
   src = fetchFromGitHub {
     owner = "Hog185";
     repo = "Lufus";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-3i0CnhGvLTXutz8CQoH5q4PwZ23lAwnUo8H5TRJx+KE=";
+    sha256 = "sha256-1nfEqKbrsJS+wfJLn1qfpivAXutp04J53HtxBchhC18=";
   };
 
   propagatedBuildInputs = with python313Packages; [
