From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/93] python3Packages.peblar: 0.5.1 -> 1.0.1
Date: Wed, 02 Sep 2026 20:39:47 +0000
Message-ID: <559280.patch.302bbae4e211@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/302bbae4e211ba13d979a475b811ce18b6299fca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peblar/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
index e7f0ad548361..f9383a3a5895 100644
--- a/pkgs/development/python-modules/peblar/default.nix
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "peblar";
-  version = "0.5.1";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-peblar";
     tag = "v${version}";
-    hash = "sha256-58PIvbl0QqOrvEc2rIieImWSnGZVIrhVAwsN+fZcWT4=";
+    hash = "sha256-YkDn67OdJlvqHEkINTD4gxPV3g8bIn7GGKgvDFRcg+U=";
   };
 
   postPatch = ''
