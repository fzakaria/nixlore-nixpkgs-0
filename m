From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlever-control: 0.5.46 -> 0.5.47
Date: Mon, 04 May 2026 01:10:53 +0000
Message-ID: <516294.patch.f09df215ef35@nixpkgs.nixlore.dev>
In-Reply-To: <516294@nixpkgs.nixlore.dev>
References: <516294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516294/commits/f09df215ef3572efb8b661d2dad2702052797414
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlever-control/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlever-control/package.nix b/pkgs/by-name/ql/qlever-control/package.nix
index 8477626654ac..ed6aeef694e1 100644
--- a/pkgs/by-name/ql/qlever-control/package.nix
+++ b/pkgs/by-name/ql/qlever-control/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "qlever-control";
-  version = "0.5.46";
+  version = "0.5.47";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qlever-dev";
     repo = "qlever-control";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vXSVrNfz4gRBCrTi0D+sXtfsAZwv7HO67zs7wh98cOY=";
+    hash = "sha256-sNTI8H7dzK4rDhLzRrf3nWSkn3Z5xHG1rU77+59CwHY=";
   };
 
   build-system = with python3Packages; [
