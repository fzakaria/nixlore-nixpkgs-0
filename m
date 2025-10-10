From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iometer: 0.1.0 -> 0.2.0
Date: Fri, 10 Oct 2025 18:48:04 +0000
Message-ID: <450754.patch.0f7315e137b5@nixpkgs.nixlore.dev>
In-Reply-To: <450754@nixpkgs.nixlore.dev>
References: <450754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450754/commits/0f7315e137b5620a715c18fee954af22f2e5a232
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iometer-gmbh/iometer.py/compare/v0.1.0...v0.2.0

Changelog: https://github.com/iometer-gmbh/iometer.py/releases/tag/v0.2.0
---
 pkgs/development/python-modules/iometer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iometer/default.nix b/pkgs/development/python-modules/iometer/default.nix
index 96c7247b92fe..5c0c271c98c2 100644
--- a/pkgs/development/python-modules/iometer/default.nix
+++ b/pkgs/development/python-modules/iometer/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "iometer";
-  version = "0.1.0";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iometer-gmbh";
     repo = "iometer.py";
     tag = "v${version}";
-    hash = "sha256-+Ox9FlS2mswCt2jaJfKuvt21byjUrnCYp3vcv1D83Rs=";
+    hash = "sha256-EKMbNAKhPRubLbCfvr93Lif2fhJ71eH2IByizG9RNZQ=";
   };
 
   build-system = [ poetry-core ];
