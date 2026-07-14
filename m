From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.georss-client: 0.19 -> 2026.6.1
Date: Tue, 14 Jul 2026 16:35:53 +0000
Message-ID: <541862.patch.57a976ec63dc@nixpkgs.nixlore.dev>
In-Reply-To: <541862@nixpkgs.nixlore.dev>
References: <541862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541862/commits/57a976ec63dc24420b30b3a7a2de61fdd13de368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/georss-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/georss-client/default.nix b/pkgs/development/python-modules/georss-client/default.nix
index 48df41452ef1..fef9ad854153 100644
--- a/pkgs/development/python-modules/georss-client/default.nix
+++ b/pkgs/development/python-modules/georss-client/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "georss-client";
-  version = "0.19";
+  version = "2026.6.1";
   pyproject = true;
   src = fetchFromGitHub {
     owner = "exxamalte";
     repo = "python-georss-client";
     tag = "v${version}";
-    hash = "sha256-+CmauNb+5mDbZXQCd8ZxZCz6FSfEPAnktkMjvQueiO0=";
+    hash = "sha256-3JaFZY6c5wlJs2yE3KJITJIeCgifzurW7chOfQubQ5w=";
   };
 
   build-system = [ setuptools ];
