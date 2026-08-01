From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynintendoauth: 1.0.2 -> 1.0.3
Date: Sat, 01 Aug 2026 22:34:22 +0000
Message-ID: <548248.patch.aa95f77eb278@nixpkgs.nixlore.dev>
In-Reply-To: <548248@nixpkgs.nixlore.dev>
References: <548248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548248/commits/aa95f77eb278d14be367bf77e761d91830c07413
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynintendoauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynintendoauth/default.nix b/pkgs/development/python-modules/pynintendoauth/default.nix
index c235e38e9f30..f6ee787ebcdd 100644
--- a/pkgs/development/python-modules/pynintendoauth/default.nix
+++ b/pkgs/development/python-modules/pynintendoauth/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pynintendoauth";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pantherale0";
     repo = "pynintendoauth";
     tag = version;
-    hash = "sha256-1GCeFaHHdU98ar6QLwyBI7Smzlj5XvyqPhC7Ev8uvmE=";
+    hash = "sha256-g3uE+QrYottgNETHgRmtXaw+qWpG1c40GqCFRgRLDbQ=";
   };
 
   postPatch = ''
