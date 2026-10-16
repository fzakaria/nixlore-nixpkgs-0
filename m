From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastrlock: 0.8.3 -> 0.8.4
Date: Fri, 16 Oct 2026 12:27:28 +0000
Message-ID: <574822.patch.497eafe7f95d@nixpkgs.nixlore.dev>
In-Reply-To: <574822@nixpkgs.nixlore.dev>
References: <574822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574822/commits/497eafe7f95db91091bccca266facfe12455bc15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastrlock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastrlock/default.nix b/pkgs/development/python-modules/fastrlock/default.nix
index 3b31e6b665dc..eaac332ffcac 100644
--- a/pkgs/development/python-modules/fastrlock/default.nix
+++ b/pkgs/development/python-modules/fastrlock/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "fastrlock";
-  version = "0.8.3";
+  version = "0.8.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "scoder";
     repo = "fastrlock";
     tag = "v${version}";
-    hash = "sha256-NB/AR6g1ZP5Atc0zwZNuXLsxg8BM67rWnx3Q6Pb0k5k=";
+    hash = "sha256-yUPptWzmJ6vr4vMR6AQUQGAxymF4e9Otu3wr6NsCbmg=";
   };
 
   nativeBuildInputs = [ cython ];
