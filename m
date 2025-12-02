From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] maintainers: drop tjni
Date: Tue, 02 Dec 2025 20:48:34 +0000
Message-ID: <467259.patch.1bf401d37c8e@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/1bf401d37c8edec76d3118d7112a2e9bf4628a1a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 0 out of 37 maintainer pings in the least 180 days.
---
 maintainers/github-teams.json                             | 4 +---
 maintainers/maintainer-list.nix                           | 8 --------
 pkgs/by-name/py/pyenv/package.nix                         | 1 -
 pkgs/by-name/ru/rustdesk-server/package.nix               | 1 -
 pkgs/by-name/xc/xcaddy/package.nix                        | 3 ---
 .../python-modules/click-command-tree/default.nix         | 1 -
 pkgs/development/python-modules/cmake/default.nix         | 1 -
 pkgs/development/python-modules/dbt-bigquery/default.nix  | 1 -
 pkgs/development/python-modules/dbt-core/default.nix      | 1 -
 pkgs/development/python-modules/dbt-extractor/default.nix | 1 -
 pkgs/development/python-modules/dbt-postgres/default.nix  | 1 -
 pkgs/development/python-modules/dbt-redshift/default.nix  | 1 -
 pkgs/development/python-modules/dbt-snowflake/default.nix | 1 -
 pkgs/development/python-modules/dill/default.nix          | 1 -
 .../python-modules/hatch-fancy-pypi-readme/default.nix    | 1 -
 pkgs/development/python-modules/hologram/default.nix      | 1 -
 pkgs/development/python-modules/mashumaro/default.nix     | 1 -
 .../python-modules/minimal-snowplow-tracker/default.nix   | 1 -
 pkgs/development/python-modules/ninja/default.nix         | 1 -
 .../python-modules/oldest-supported-numpy/default.nix     | 1 -
 pkgs/development/python-modules/pymumble/default.nix      | 1 -
 .../development/python-modules/pytest-ansible/default.nix | 1 -
 pkgs/development/python-modules/repeated-test/default.nix | 1 -
 .../python-modules/setuptools-git-versioning/default.nix  | 1 -
 pkgs/development/python-modules/tiny-proxy/default.nix    | 1 -
 25 files changed, 1 insertion(+), 36 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 74d1488b5c36..4d16d9dbd75e 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -894,9 +894,7 @@
       "winterqt": 78392041,
       "zowoq": 59103226
     },
-    "members": {
-      "tjni": 3806110
-    },
+    "members": {},
     "name": "rust"
   },
   "scala": {
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6653e4175c2a..56c3b743c420 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26411,14 +26411,6 @@
     githubId = 36288711;
     name = "Tim Keller";
   };
-  tjni = {
-    email = "43ngvg@masqt.com";
-    matrix = "@tni:matrix.org";
-    name = "Theodore Ni";
-    github = "tjni";
-    githubId = 3806110;
-    keys = [ { fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4"; } ];
-  };
   tkerber = {
     email = "tk@drwx.org";
     github = "tkerber";
diff --git a/pkgs/by-name/py/pyenv/package.nix b/pkgs/by-name/py/pyenv/package.nix
index 0bb32969e0ca..b2765ada8ccb 100644
--- a/pkgs/by-name/py/pyenv/package.nix
+++ b/pkgs/by-name/py/pyenv/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/pyenv/pyenv";
     changelog = "https://github.com/pyenv/pyenv/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ tjni ];
     platforms = platforms.all;
     mainProgram = "pyenv";
   };
diff --git a/pkgs/by-name/ru/rustdesk-server/package.nix b/pkgs/by-name/ru/rustdesk-server/package.nix
index 29c7b81c4b5d..34f0e6d0f617 100644
--- a/pkgs/by-name/ru/rustdesk-server/package.nix
+++ b/pkgs/by-name/ru/rustdesk-server/package.nix
@@ -50,7 +50,6 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       gaelreyrol
-      tjni
     ];
   };
 }
diff --git a/pkgs/by-name/xc/xcaddy/package.nix b/pkgs/by-name/xc/xcaddy/package.nix
index 1d36762b9958..bc0f688a512b 100644
--- a/pkgs/by-name/xc/xcaddy/package.nix
+++ b/pkgs/by-name/xc/xcaddy/package.nix
@@ -35,8 +35,5 @@ buildGoModule rec {
     description = "Build Caddy with plugins";
     mainProgram = "xcaddy";
     license = licenses.asl20;
-    maintainers = with maintainers; [
-      tjni
-    ];
   };
 }
diff --git a/pkgs/development/python-modules/click-command-tree/default.nix b/pkgs/development/python-modules/click-command-tree/default.nix
index 2d697adc97f2..6ebdbe142851 100644
--- a/pkgs/development/python-modules/click-command-tree/default.nix
+++ b/pkgs/development/python-modules/click-command-tree/default.nix
@@ -30,6 +30,5 @@ buildPythonPackage rec {
     description = "Click plugin to show the command tree of your CLI";
     homepage = "https://github.com/whwright/click-command-tree";
     license = licenses.mit;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/cmake/default.nix b/pkgs/development/python-modules/cmake/default.nix
index 312b634161f5..44211597c026 100644
--- a/pkgs/development/python-modules/cmake/default.nix
+++ b/pkgs/development/python-modules/cmake/default.nix
@@ -35,6 +35,5 @@ buildPythonPackage {
     '';
     homepage = "https://github.com/scikit-build/cmake-python-distributions";
     license = licenses.asl20;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index e74bf9d319aa..6c814ab806d3 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -61,6 +61,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/dbt-labs/dbt-bigquery";
     changelog = "https://github.com/dbt-labs/dbt-bigquery/blob/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 4d2c4212dead..79c2b8a759c7 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -124,7 +124,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       mausch
-      tjni
     ];
     mainProgram = "dbt";
   };
diff --git a/pkgs/development/python-modules/dbt-extractor/default.nix b/pkgs/development/python-modules/dbt-extractor/default.nix
index 9474194a4eb3..6566c4731cc4 100644
--- a/pkgs/development/python-modules/dbt-extractor/default.nix
+++ b/pkgs/development/python-modules/dbt-extractor/default.nix
@@ -45,7 +45,6 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       mausch
-      tjni
     ];
   };
 }
diff --git a/pkgs/development/python-modules/dbt-postgres/default.nix b/pkgs/development/python-modules/dbt-postgres/default.nix
index 2db1292cb24c..0b831ab2e73e 100644
--- a/pkgs/development/python-modules/dbt-postgres/default.nix
+++ b/pkgs/development/python-modules/dbt-postgres/default.nix
@@ -46,6 +46,5 @@ buildPythonPackage rec {
     description = "Plugin enabling dbt to work with a Postgres database";
     homepage = "https://github.com/dbt-labs/dbt-core";
     license = licenses.asl20;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index 91b9d9b30b1c..de7c86ca1d6a 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -52,6 +52,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/dbt-labs/dbt-redshift";
     changelog = "https://github.com/dbt-labs/dbt-redshift/blob/${version}/CHANGELOG.md";
     license = licenses.asl20;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index 3bf8f1f59817..9236175562fd 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -48,6 +48,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-snowflake";
     changelog = "https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-snowflake/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
index 30ba3551f269..767af0ded1a2 100644
--- a/pkgs/development/python-modules/dill/default.nix
+++ b/pkgs/development/python-modules/dill/default.nix
@@ -44,6 +44,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/uqfoundation/dill/";
     changelog = "https://github.com/uqfoundation/dill/releases/tag/dill-${version}";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix b/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix
index 61b5824ba7b7..fef25b9aeaae 100644
--- a/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix
+++ b/pkgs/development/python-modules/hatch-fancy-pypi-readme/default.nix
@@ -49,6 +49,5 @@ buildPythonPackage rec {
     mainProgram = "hatch-fancy-pypi-readme";
     homepage = "https://github.com/hynek/hatch-fancy-pypi-readme";
     license = licenses.mit;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/hologram/default.nix b/pkgs/development/python-modules/hologram/default.nix
index b908e4126552..9d17983e152a 100644
--- a/pkgs/development/python-modules/hologram/default.nix
+++ b/pkgs/development/python-modules/hologram/default.nix
@@ -53,7 +53,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       mausch
-      tjni
     ];
   };
 }
diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
index 80f763451ffe..fec7525ca49d 100644
--- a/pkgs/development/python-modules/mashumaro/default.nix
+++ b/pkgs/development/python-modules/mashumaro/default.nix
@@ -54,6 +54,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/Fatal1ty/mashumaro";
     changelog = "https://github.com/Fatal1ty/mashumaro/releases/tag/${src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
index dc04cb99178a..2cf47bd6c186 100644
--- a/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
+++ b/pkgs/development/python-modules/minimal-snowplow-tracker/default.nix
@@ -32,7 +32,6 @@ buildPythonPackage rec {
     license = licenses.asl20;
     maintainers = with maintainers; [
       mausch
-      tjni
     ];
   };
 }
diff --git a/pkgs/development/python-modules/ninja/default.nix b/pkgs/development/python-modules/ninja/default.nix
index 6f9785e47664..d37cf0bffec9 100644
--- a/pkgs/development/python-modules/ninja/default.nix
+++ b/pkgs/development/python-modules/ninja/default.nix
@@ -45,7 +45,6 @@ buildPythonPackage {
     license = licenses.asl20;
     maintainers = with maintainers; [
       _999eagle
-      tjni
     ];
   };
 }
diff --git a/pkgs/development/python-modules/oldest-supported-numpy/default.nix b/pkgs/development/python-modules/oldest-supported-numpy/default.nix
index 4cd90976e8d7..0ac12dfffdac 100644
--- a/pkgs/development/python-modules/oldest-supported-numpy/default.nix
+++ b/pkgs/development/python-modules/oldest-supported-numpy/default.nix
@@ -35,6 +35,5 @@ buildPythonPackage rec {
     description = "Meta-package providing the oldest supported Numpy for a given Python version and platform";
     homepage = "https://github.com/scipy/oldest-supported-numpy";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/pymumble/default.nix b/pkgs/development/python-modules/pymumble/default.nix
index e6214b6a9023..f49acec8ad98 100644
--- a/pkgs/development/python-modules/pymumble/default.nix
+++ b/pkgs/development/python-modules/pymumble/default.nix
@@ -49,7 +49,6 @@ buildPythonPackage {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [
       thelegy
-      tjni
     ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest-ansible/default.nix b/pkgs/development/python-modules/pytest-ansible/default.nix
index 26dad1e1409c..1d12c30aec00 100644
--- a/pkgs/development/python-modules/pytest-ansible/default.nix
+++ b/pkgs/development/python-modules/pytest-ansible/default.nix
@@ -98,7 +98,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/ansible-community/pytest-ansible/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [
-      tjni
       robsliwi
     ];
   };
diff --git a/pkgs/development/python-modules/repeated-test/default.nix b/pkgs/development/python-modules/repeated-test/default.nix
index 3a3531458eed..a7a284930a5f 100644
--- a/pkgs/development/python-modules/repeated-test/default.nix
+++ b/pkgs/development/python-modules/repeated-test/default.nix
@@ -31,6 +31,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/epsy/repeated_test";
     changelog = "https://github.com/epsy/repeated_test/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/setuptools-git-versioning/default.nix b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
index f237e9e9934a..993ce0323722 100644
--- a/pkgs/development/python-modules/setuptools-git-versioning/default.nix
+++ b/pkgs/development/python-modules/setuptools-git-versioning/default.nix
@@ -76,6 +76,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/dolfinus/setuptools-git-versioning";
     changelog = "https://github.com/dolfinus/setuptools-git-versioning/blob/${src.rev}/CHANGELOG.rst";
     license = licenses.mit;
-    maintainers = with maintainers; [ tjni ];
   };
 }
diff --git a/pkgs/development/python-modules/tiny-proxy/default.nix b/pkgs/development/python-modules/tiny-proxy/default.nix
index cc2ece83fc9e..37632d6528d5 100644
--- a/pkgs/development/python-modules/tiny-proxy/default.nix
+++ b/pkgs/development/python-modules/tiny-proxy/default.nix
@@ -35,6 +35,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/romis2012/tiny-proxy";
     changelog = "https://github.com/romis2012/tiny-proxy/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ tjni ];
   };
 }
