From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.micawber: 0.5.6 -> 0.6.2
Date: Sat, 10 Jan 2026 09:58:32 +0000
Message-ID: <478683.patch.a43935567e0b@nixpkgs.nixlore.dev>
In-Reply-To: <478683@nixpkgs.nixlore.dev>
References: <478683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478683/commits/a43935567e0b5384abeca5e8a392aa2c57ee0540
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/micawber/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
index a4cec517c377..1c991940adcb 100644
--- a/pkgs/development/python-modules/micawber/default.nix
+++ b/pkgs/development/python-modules/micawber/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "micawber";
-  version = "0.5.6";
+  version = "0.6.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-INxOB0wXp0GIC0ic8lWIRcBQmH9beWyP8H6i/wEajI0=";
+    hash = "sha256-zATBml4Os2FbjNldWu/a1c3k9SphwS1FBxcn3+Ext2A=";
   };
 
   propagatedBuildInputs = [ beautifulsoup4 ];
