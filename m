From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svg-path: 7.0 -> 7.1
Date: Sun, 12 Jul 2026 23:10:35 +0000
Message-ID: <541242.patch.9b93a10cd1f6@nixpkgs.nixlore.dev>
In-Reply-To: <541242@nixpkgs.nixlore.dev>
References: <541242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541242/commits/9b93a10cd1f6c1afe8751675c1db7eb61711ddfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svg-path/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svg-path/default.nix b/pkgs/development/python-modules/svg-path/default.nix
index 36ce74b5fd1b..6ccbbf7b3229 100644
--- a/pkgs/development/python-modules/svg-path/default.nix
+++ b/pkgs/development/python-modules/svg-path/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "svg.path";
-  version = "7.0";
+  version = "7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "regebro";
     repo = "svg.path";
     tag = version;
-    hash = "sha256-x1u56O3HilA7Zmkrsot6Nh9E1e88qHwYnk1ySs08tbQ=";
+    hash = "sha256-1dHswQLJnpOINyMub0U95FLoN/CML04sVPCm6nZBU4o=";
   };
 
   build-system = [ setuptools ];
