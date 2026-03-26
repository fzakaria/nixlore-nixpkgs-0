From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trino-python-client: 0.336.0 -> 0.337.0
Date: Thu, 26 Mar 2026 10:34:25 +0000
Message-ID: <503702.patch.497d38274d71@nixpkgs.nixlore.dev>
In-Reply-To: <503702@nixpkgs.nixlore.dev>
References: <503702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503702/commits/497d38274d710d4d3babfd875ddbae85e3ec9f60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trino-python-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
index dcac97f86a56..86b10c9c09c1 100644
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ b/pkgs/development/python-modules/trino-python-client/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "trino-python-client";
-  version = "0.336.0";
+  version = "0.337.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "trino-python-client";
     owner = "trinodb";
     tag = version;
-    hash = "sha256-Vii9WMcOQZy93Dlc6d0qzswQTdcYyHoRVuCqcbWUF4s=";
+    hash = "sha256-q080IbPeck5Ru+3T2jChhNXi05CYPSO8ncf3KI62cRw=";
   };
 
   build-system = [ setuptools ];
