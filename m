From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trino-python-client: 0.337.0 -> 0.338.0
Date: Tue, 07 Jul 2026 14:48:04 +0000
Message-ID: <539292.patch.1bd86dabb6cf@nixpkgs.nixlore.dev>
In-Reply-To: <539292@nixpkgs.nixlore.dev>
References: <539292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539292/commits/1bd86dabb6cf80d9e5861a074c6da69c63dd12b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trino-python-client/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
index 86b10c9c09c1..ffab91253b22 100644
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ b/pkgs/development/python-modules/trino-python-client/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "trino-python-client";
-  version = "0.337.0";
+  version = "0.338.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "trino-python-client";
     owner = "trinodb";
     tag = version;
-    hash = "sha256-q080IbPeck5Ru+3T2jChhNXi05CYPSO8ncf3KI62cRw=";
+    hash = "sha256-kWbqzdeOkzjhcaQOS4bCUnXFILpurtVE3N3KLoqSeds=";
   };
 
   build-system = [ setuptools ];
