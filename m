From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: 1.2.1 -> 1.2.2
Date: Mon, 06 Apr 2026 19:24:36 +0000
Message-ID: <507352.patch.df0d5f4e1604@nixpkgs.nixlore.dev>
In-Reply-To: <507352@nixpkgs.nixlore.dev>
References: <507352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507352/commits/df0d5f4e1604a1ab1d70fe5a4f794242ff98d8cb
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/Cargo.lock  | 4 ++--
 pkgs/development/python-modules/primp/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/primp/Cargo.lock b/pkgs/development/python-modules/primp/Cargo.lock
index efd3b54351ae..de7423fd9a5e 100644
--- a/pkgs/development/python-modules/primp/Cargo.lock
+++ b/pkgs/development/python-modules/primp/Cargo.lock
@@ -1909,7 +1909,7 @@ dependencies = [
 
 [[package]]
 name = "primp"
-version = "1.2.1"
+version = "1.2.2"
 dependencies = [
  "criterion",
  "h2",
@@ -1925,7 +1925,7 @@ dependencies = [
 
 [[package]]
 name = "primp-python"
-version = "1.2.1"
+version = "1.2.2"
 dependencies = [
  "anyhow",
  "bytes",
diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 13ea9755691c..414450b6acbf 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primp";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "primp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3NAu8hAHdazsV+KEH7gUms8XGKW84nasHnygIz5jRa8=";
+    hash = "sha256-AOMlf7Qo9CJFyEUXdtQuwnFQVBzejHTc6UHie/OlHOo=";
   };
 
   # The Cargo.lock is not pushed upstream
