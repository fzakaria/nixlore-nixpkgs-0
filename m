From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.energyzero: 5.0.0 -> 5.0.1
Date: Wed, 14 Jan 2026 12:15:22 +0000
Message-ID: <480021.patch.7d109aeaaeab@nixpkgs.nixlore.dev>
In-Reply-To: <480021@nixpkgs.nixlore.dev>
References: <480021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480021/commits/7d109aeaaeab9dd67ac48a888e8ee6e48ac54573
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/energyzero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energyzero/default.nix b/pkgs/development/python-modules/energyzero/default.nix
index dee80614ff94..85f0d98231a0 100644
--- a/pkgs/development/python-modules/energyzero/default.nix
+++ b/pkgs/development/python-modules/energyzero/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "energyzero";
-  version = "5.0.0";
+  version = "5.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
     repo = "python-energyzero";
     tag = "v${version}";
-    hash = "sha256-gX8clg0xqIhk8/RYV6P5exnzXPLmYLGUX65Y0Nwt2F8=";
+    hash = "sha256-Yse6JUT7EefSFOjCsI5/WeBmzkV6lh2rhVX121BgKHE=";
   };
 
   postPatch = ''
