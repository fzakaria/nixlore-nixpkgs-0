From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.drf-standardized-errors: 0.15.0 -> 0.16.0
Date: Thu, 07 May 2026 12:08:39 +0000
Message-ID: <517654.patch.fde085f18c59@nixpkgs.nixlore.dev>
In-Reply-To: <517654@nixpkgs.nixlore.dev>
References: <517654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517654/commits/fde085f18c59aa6728f4fc70b22317eb3f96dc74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drf-standardized-errors/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/drf-standardized-errors/default.nix b/pkgs/development/python-modules/drf-standardized-errors/default.nix
index e1b116229d15..100549c87571 100644
--- a/pkgs/development/python-modules/drf-standardized-errors/default.nix
+++ b/pkgs/development/python-modules/drf-standardized-errors/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "drf-standardized-errors";
-  version = "0.15.0";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ghazi-git";
     repo = "drf-standardized-errors";
     tag = "v${version}";
-    hash = "sha256-OM1bTqM3yQSPuerTrq5FKTf5eKpZsF6/QgupMtnnT4Q=";
+    hash = "sha256-M1wJIsrs4cimtG3bJloIycHnogEPFpvDRD+3u7Th9uQ=";
   };
 
   build-system = [ flit-core ];
