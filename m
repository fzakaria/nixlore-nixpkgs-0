From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-dactyl: 2.1.3 -> 2.1.4
Date: Wed, 09 Dec 2026 05:26:16 +0000
Message-ID: <599696.patch.5f482b3b6bd2@nixpkgs.nixlore.dev>
In-Reply-To: <599696@nixpkgs.nixlore.dev>
References: <599696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599696/commits/5f482b3b6bd27553cfe78f26ffa3b183813a5399
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-dactyl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-dactyl/default.nix b/pkgs/development/python-modules/py-dactyl/default.nix
index 6b5e3b929c43..d1403454bdb8 100644
--- a/pkgs/development/python-modules/py-dactyl/default.nix
+++ b/pkgs/development/python-modules/py-dactyl/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "py-dactyl";
-  version = "2.1.3";
+  version = "2.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamkubi";
     repo = "pydactyl";
     tag = "v${version}";
-    hash = "sha256-WgsykxwcpUasbYJdhM2s/+a7SaORzA7mW+9AhORxcbA=";
+    hash = "sha256-8N5ytFuge0ahOdTz/vOkyi9hLrJlrIALu16h5lNpGFA=";
   };
 
   build-system = [ setuptools ];
