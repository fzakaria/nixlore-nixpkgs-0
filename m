From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tabcmd: 2.0.20 -> 2.0.33
Date: Tue, 27 Oct 2026 23:45:18 +0000
Message-ID: <579854.patch.6c8f2aed8b0a@nixpkgs.nixlore.dev>
In-Reply-To: <579854@nixpkgs.nixlore.dev>
References: <579854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579854/commits/6c8f2aed8b0a4130df6c397397e8c7aa8c9164ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tabcmd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tabcmd/default.nix b/pkgs/development/python-modules/tabcmd/default.nix
index c07319fbe6c8..5b6b55be0d5a 100644
--- a/pkgs/development/python-modules/tabcmd/default.nix
+++ b/pkgs/development/python-modules/tabcmd/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "tabcmd";
-  version = "2.0.20";
+  version = "2.0.33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tableau";
     repo = "tabcmd";
     tag = "v${version}";
-    hash = "sha256-BviaCIav8rz37ac126KS4p54gbxzd6vs1p5kTy42bv4=";
+    hash = "sha256-4em+SIhxXFKmWmRxciq7exBBvfEssWTL3BHRCATOJKU=";
   };
 
   prePatch = ''
