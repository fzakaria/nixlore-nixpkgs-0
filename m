From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataclass-wizard: 0.39.1 -> 1.0.0
Date: Fri, 03 Jul 2026 12:41:22 +0000
Message-ID: <538110.patch.c79b92db542b@nixpkgs.nixlore.dev>
In-Reply-To: <538110@nixpkgs.nixlore.dev>
References: <538110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538110/commits/c79b92db542b3ffe45887175882910ca38b7026f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataclass-wizard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dataclass-wizard/default.nix b/pkgs/development/python-modules/dataclass-wizard/default.nix
index 8f093ae406a9..7f122f26ec29 100644
--- a/pkgs/development/python-modules/dataclass-wizard/default.nix
+++ b/pkgs/development/python-modules/dataclass-wizard/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dataclass-wizard";
-  version = "0.39.1";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rnag";
     repo = "dataclass-wizard";
     tag = "v${version}";
-    hash = "sha256-X4/qe1nv/NwUvQGvVqbqIgi9Ej43jwJjzXyMaKAtN2A=";
+    hash = "sha256-tp7GnkCFCSnP13MKMO5rOkzrlTOuLCh/Zjfgz/Whgs0=";
   };
 
   build-system = [ setuptools ];
