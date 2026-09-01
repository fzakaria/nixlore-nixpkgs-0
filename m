From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.biocutils: add changelog to meta
Date: Tue, 01 Sep 2026 18:52:41 +0000
Message-ID: <558885.patch.2928e986767d@nixpkgs.nixlore.dev>
In-Reply-To: <558885@nixpkgs.nixlore.dev>
References: <558885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558885/commits/2928e986767dd4667aaa19e2d132e4b559486606
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biocutils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/biocutils/default.nix b/pkgs/development/python-modules/biocutils/default.nix
index 537eb54981d0..1a1d0828d274 100644
--- a/pkgs/development/python-modules/biocutils/default.nix
+++ b/pkgs/development/python-modules/biocutils/default.nix
@@ -42,6 +42,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Miscellaneous utilities for BiocPy, mostly to mimic base functionality in R";
     homepage = "https://github.com/BiocPy/BiocUtils";
+    changelog = "https://github.com/BiocPy/biocutils/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ b-rodrigues ];
   };
