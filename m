From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.junitparser: 4.0.2 -> 5.0.0
Date: Sat, 04 Apr 2026 04:03:54 +0000
Message-ID: <506491.patch.24eeb3b56ad5@nixpkgs.nixlore.dev>
In-Reply-To: <506491@nixpkgs.nixlore.dev>
References: <506491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506491/commits/24eeb3b56ad53b2d4a37e8429e8270e9d9f30f50
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/junitparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
index 6e8471c8a02c..d476d86775a9 100644
--- a/pkgs/development/python-modules/junitparser/default.nix
+++ b/pkgs/development/python-modules/junitparser/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "junitparser";
-  version = "4.0.2";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "weiwei";
     repo = "junitparser";
     tag = version;
-    hash = "sha256-+81n5xW9SEE+NZbYKxXu6xupoq4/haUZokVardh43iM=";
+    hash = "sha256-I/bQQPT6b6PTZ9bIlWCQmN/gUWnVIO42xtJh/g7L79A=";
   };
 
   build-system = [ setuptools ];
