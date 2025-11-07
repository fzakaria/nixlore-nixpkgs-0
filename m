From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.redshift-connector: 2.1.8 -> 2.1.9
Date: Fri, 07 Nov 2025 01:17:19 +0000
Message-ID: <459321.patch.e1604ac22848@nixpkgs.nixlore.dev>
In-Reply-To: <459321@nixpkgs.nixlore.dev>
References: <459321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459321/commits/e1604ac22848b472463e5ffd4d4a4945eef35251
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/redshift-connector/default.nix            | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
index 249a9807bfe5..50da7338b7e7 100644
--- a/pkgs/development/python-modules/redshift-connector/default.nix
+++ b/pkgs/development/python-modules/redshift-connector/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "redshift-connector";
-  version = "2.1.8";
+  version = "2.1.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-redshift-python-driver";
     tag = "v${version}";
-    hash = "sha256-q8TQYiPmm3w9Bh4+gvVW5XAa4FZ3+/MZqZL0RCgl77E=";
+    hash = "sha256-x0VhICEtZZz4Q7btCl7nP0D+YHPIKqbEUWnrEekJpt0=";
   };
 
   # remove addops as they add test directory and coverage parameters to pytest
@@ -43,6 +43,7 @@ buildPythonPackage rec {
   dependencies = [
     beautifulsoup4
     boto3
+    botocore
     lxml
     packaging
     pytz
