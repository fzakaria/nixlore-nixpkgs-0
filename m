From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logging-journald: 0.6.7 -> 0.6.11
Date: Sat, 23 Aug 2025 08:23:08 +0000
Message-ID: <436122.patch.bfcb3cc87217@nixpkgs.nixlore.dev>
In-Reply-To: <436122@nixpkgs.nixlore.dev>
References: <436122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436122/commits/bfcb3cc87217777dc4ef362339b1133ab7c936b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/logging-journald/default.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/logging-journald/default.nix b/pkgs/development/python-modules/logging-journald/default.nix
index 3dd36d8d1b2b..10a92cbbe798 100644
--- a/pkgs/development/python-modules/logging-journald/default.nix
+++ b/pkgs/development/python-modules/logging-journald/default.nix
@@ -8,16 +8,16 @@
 
 buildPythonPackage rec {
   pname = "logging-journald";
-  version = "0.6.7";
-  format = "pyproject";
+  version = "0.6.11";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "logging-journald";
     tag = version;
-    hash = "sha256-RQ9opkAOZfhYuqOXJ2Mtnig8soL+lCveYH2YdXL1AGM=";
+    hash = "sha256-L68Trq4dii25sYr3Fm2aU8w9nzpkU2F6t3OeNnny0mE=";
   };
 
   nativeBuildInputs = [ poetry-core ];
