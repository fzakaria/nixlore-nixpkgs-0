From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hawkmoth: 0.21.0 -> 0.22.0
Date: Fri, 24 Oct 2025 17:13:10 +0000
Message-ID: <455301.patch.e0f14b9804f9@nixpkgs.nixlore.dev>
In-Reply-To: <455301@nixpkgs.nixlore.dev>
References: <455301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455301/commits/e0f14b9804f9a287f97e159f1f4bd2bcf6e24f57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hawkmoth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hawkmoth/default.nix b/pkgs/development/python-modules/hawkmoth/default.nix
index 03520ea155a6..9201a67f9584 100644
--- a/pkgs/development/python-modules/hawkmoth/default.nix
+++ b/pkgs/development/python-modules/hawkmoth/default.nix
@@ -17,14 +17,14 @@ let
 in
 buildPythonPackage rec {
   pname = "hawkmoth";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jnikula";
     repo = "hawkmoth";
     tag = "v${version}";
-    hash = "sha256-ePi7whsibStYwG75Eso7A0GkSbn8JesacaDU5IRF9iE=";
+    hash = "sha256-iFyTayPC4TWOfTZrfJJILJyi5BWrsVLwnSFnSeMpB2c=";
   };
 
   build-system = [ hatchling ];
