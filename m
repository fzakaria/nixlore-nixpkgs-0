From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trino: 0.338.0 -> 0.340.0
Date: Fri, 27 Nov 2026 00:48:51 +0000
Message-ID: <593928.patch.8e3883981822@nixpkgs.nixlore.dev>
In-Reply-To: <593928@nixpkgs.nixlore.dev>
References: <593928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593928/commits/8e3883981822fd49d6937ab3ee90a3a09ed8a0e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trino/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trino/default.nix b/pkgs/development/python-modules/trino/default.nix
index f03ab59189fe..9479030df951 100644
--- a/pkgs/development/python-modules/trino/default.nix
+++ b/pkgs/development/python-modules/trino/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "trino";
-  version = "0.338.0";
+  version = "0.340.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "trino-python-client";
     owner = "trinodb";
     tag = version;
-    hash = "sha256-kWbqzdeOkzjhcaQOS4bCUnXFILpurtVE3N3KLoqSeds=";
+    hash = "sha256-aAxLy83xf4ZDpE7JmpgtWOnfzdHQ+MTUx/4VNYC6Am4=";
   };
 
   build-system = [ setuptools ];
