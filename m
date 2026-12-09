From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.greeclimate: 4.3.3 -> 4.3.5
Date: Wed, 09 Dec 2026 16:42:38 +0000
Message-ID: <599916.patch.a9865569f538@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/a9865569f5383a7822fbeaf5d90c7100b033962a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greeclimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
index 2fb75cd415d9..f1d2778510cd 100644
--- a/pkgs/development/python-modules/greeclimate/default.nix
+++ b/pkgs/development/python-modules/greeclimate/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "greeclimate";
-  version = "4.3.3";
+  version = "4.3.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "greeclimate";
     tag = "v${version}";
-    hash = "sha256-e8GMss5SR5EfaTkQYkVRTOejX7KPxIzc9vhFRsB/Zek=";
+    hash = "sha256-ohacWiKv++PW9xUdaXO7iAa2q4+LHgDQgQaePzDbV+I=";
   };
 
   pythonRelaxDeps = [ "pycryptodome" ];
