From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.swh-scheduler: 3.3.0 -> 3.3.1
Date: Tue, 26 May 2026 21:28:05 +0000
Message-ID: <524599.patch.2322a7b51c91@nixpkgs.nixlore.dev>
In-Reply-To: <524599@nixpkgs.nixlore.dev>
References: <524599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524599/commits/2322a7b51c91193b45e2139ee3a765e8f669bc31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/swh-scheduler/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/swh-scheduler/default.nix b/pkgs/development/python-modules/swh-scheduler/default.nix
index 947590aab44f..f6e0e34d5fd0 100644
--- a/pkgs/development/python-modules/swh-scheduler/default.nix
+++ b/pkgs/development/python-modules/swh-scheduler/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swh-scheduler";
-  version = "3.3.0";
+  version = "3.3.1";
   pyproject = true;
 
   src = fetchFromGitLab {
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "devel";
     repo = "swh-scheduler";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kv5QH3sj/InKOSjxGtwVxtoAluHx5eIxO5GqcbOs0NY=";
+    hash = "sha256-VsgF5zmrMPuXrRsxb4YBx+hXkFltxgbgskAe0b3k9bw=";
   };
 
   build-system = [
@@ -48,11 +48,6 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
-  pythonRelaxDeps = [
-    # we patched click 8.2.1
-    "click"
-  ];
-
   dependencies = [
     celery
     flask
