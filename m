From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yte: 1.9.3 -> 1.9.4
Date: Wed, 03 Dec 2025 19:08:55 +0000
Message-ID: <467562.patch.1aebd6ee67f8@nixpkgs.nixlore.dev>
In-Reply-To: <467562@nixpkgs.nixlore.dev>
References: <467562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467562/commits/1aebd6ee67f8fa367bee7b0d97992ea7b4d24a45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yte/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yte/default.nix b/pkgs/development/python-modules/yte/default.nix
index ac947c9e8dcf..e4ae941a803e 100644
--- a/pkgs/development/python-modules/yte/default.nix
+++ b/pkgs/development/python-modules/yte/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "yte";
-  version = "1.9.3";
+  version = "1.9.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "koesterlab";
     repo = "yte";
     tag = "v${version}";
-    hash = "sha256-NaBzcy0HJ7IVR8Gto9NM0T+72qTl1ZS4i+2tq431O/M=";
+    hash = "sha256-TpY13HYBZ4qL2W6sPdoM+bpHcEOi0rwubCbFa4zm2I0=";
   };
 
   build-system = [ uv-build ];
