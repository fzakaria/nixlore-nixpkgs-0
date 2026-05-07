From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starsessions: 2.2.1 -> .2.2.0
Date: Thu, 07 May 2026 08:13:53 +0000
Message-ID: <517582.patch.9ff5dc67fa0d@nixpkgs.nixlore.dev>
In-Reply-To: <517582@nixpkgs.nixlore.dev>
References: <517582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517582/commits/9ff5dc67fa0d641351a9f44cb9d8671f5d59781f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starsessions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starsessions/default.nix b/pkgs/development/python-modules/starsessions/default.nix
index 9fbd1de35674..b18044fd19d2 100644
--- a/pkgs/development/python-modules/starsessions/default.nix
+++ b/pkgs/development/python-modules/starsessions/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "starsessions";
-  version = "2.2.1";
+  version = ".2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alex-oleshkevich";
     repo = "starsessions";
     tag = "v${version}";
-    hash = "sha256-JI044sn6LQI37PvSLdz2dooa3v5qdHmp6DZD0p7VzJU=";
+    hash = "sha256-CR8eMyYyr+iFf2l1QE0N762LdkxemOayn/s++mBZRqA=";
   };
 
   build-system = [ poetry-core ];
