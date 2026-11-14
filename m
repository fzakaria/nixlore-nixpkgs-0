From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brutecraber: 0.10.0 -> 0.10.1
Date: Sat, 14 Nov 2026 15:09:11 +0000
Message-ID: <588225.patch.3d13f429cf94@nixpkgs.nixlore.dev>
In-Reply-To: <588225@nixpkgs.nixlore.dev>
References: <588225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588225/commits/3d13f429cf947af779f78136117e09ff8b3e0b59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Erikgavs/brutecraber/compare/0.10.0...0.10.1

Changelog: https://github.com/Erikgavs/brutecraber/blob/refs/tags/0.10.1/CHANGELOG.md
---
 pkgs/by-name/br/brutecraber/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brutecraber/package.nix b/pkgs/by-name/br/brutecraber/package.nix
index a53ddd1f76bb..ea8da417199e 100644
--- a/pkgs/by-name/br/brutecraber/package.nix
+++ b/pkgs/by-name/br/brutecraber/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brutecraber";
-  version = "0.10.0";
+  version = "0.10.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Erikgavs";
     repo = "brutecraber";
     tag = finalAttrs.version;
-    hash = "sha256-2NbSqLa9+NIkdmiuSsX243xoZXc5DL1canlC/31nWXU=";
+    hash = "sha256-i2bhScXYZgdhT15NJYtGmqQXOAqZMlTDVSgkbDIRhfY=";
   };
 
-  cargoHash = "sha256-+jBNcwgR+HNzfDZ+SBFl+zmQgGJpl7ZyQzBRrDpZmPU=";
+  cargoHash = "sha256-PY041MrcsFWLQF5fmsdU+YEABcxsXkuvqyWSEM4oxBM=";
 
   buildInputs = [ ocl-icd ];
 
