From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pyscf: 2.12.1-unstable-2026-03-21 -> 2.13.0
Date: Wed, 06 May 2026 14:50:47 +0000
Message-ID: <517332.patch.439c1e89371c@nixpkgs.nixlore.dev>
In-Reply-To: <517332@nixpkgs.nixlore.dev>
References: <517332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517332/commits/439c1e89371cdd509456d095e6dcf954a1a76f44
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 06c78b371ff3..9028317762b5 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage {
   pname = "pyscf";
-  version = "2.12.1-unstable-2026-03-21";
+  version = "2.13.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
