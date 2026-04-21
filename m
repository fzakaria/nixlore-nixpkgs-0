From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-treenode: 0.23.3 -> 0.24.0
Date: Tue, 21 Apr 2026 05:33:28 +0000
Message-ID: <511985.patch.e61c96958d20@nixpkgs.nixlore.dev>
In-Reply-To: <511985@nixpkgs.nixlore.dev>
References: <511985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511985/commits/e61c96958d20c7ee7770235c2e020d6061574997
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-treenode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-treenode/default.nix b/pkgs/development/python-modules/django-treenode/default.nix
index 60432e4b83f5..e7959e3fce35 100644
--- a/pkgs/development/python-modules/django-treenode/default.nix
+++ b/pkgs/development/python-modules/django-treenode/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "django-treenode";
-  version = "0.23.3";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "django-treenode";
     tag = version;
-    hash = "sha256-EinTO794JMUjH25WFo5LJh5HWQoOjq8hI0RR2z7u6+c=";
+    hash = "sha256-ZdoFUYgPbfS7ORqd1kVh+XpJetZZ4alEkaVu5jqw5II=";
   };
 
   build-system = [
