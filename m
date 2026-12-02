From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-rf: 2.2.0 -> 2.3.0
Date: Wed, 02 Dec 2026 10:43:31 +0000
Message-ID: <596549.patch.746e9052a8a1@nixpkgs.nixlore.dev>
In-Reply-To: <596549@nixpkgs.nixlore.dev>
References: <596549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596549/commits/746e9052a8a10e1dfe63e8307c29ced28a2c3930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-rf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index eb6e20d8ba6d..abafbd2989e4 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scikit-rf";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-rf";
     repo = "scikit-rf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g8JDTGwvijnS0LJBHn50gdfahqMovs+A1uWDAyZdHu0=";
+    hash = "sha256-uYbgb4OTNvNhQxju5jYR8HRyFDpq9gCQmb86ZKsHzpM=";
   };
 
   build-system = [ setuptools ];
