From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-treenode: 0.24.0 -> 0.25.0
Date: Tue, 01 Sep 2026 16:03:23 +0000
Message-ID: <558839.patch.58e6137f99c7@nixpkgs.nixlore.dev>
In-Reply-To: <558839@nixpkgs.nixlore.dev>
References: <558839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558839/commits/58e6137f99c79b3a18ebaf00681b8f5262944c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-treenode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-treenode/default.nix b/pkgs/development/python-modules/django-treenode/default.nix
index e7959e3fce35..b4ba4e79728b 100644
--- a/pkgs/development/python-modules/django-treenode/default.nix
+++ b/pkgs/development/python-modules/django-treenode/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "django-treenode";
-  version = "0.24.0";
+  version = "0.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fabiocaccamo";
     repo = "django-treenode";
     tag = version;
-    hash = "sha256-ZdoFUYgPbfS7ORqd1kVh+XpJetZZ4alEkaVu5jqw5II=";
+    hash = "sha256-MsMNKptwxBNHgW+0juIkJCD8qdXvXzorwL/DnL+FqgQ=";
   };
 
   build-system = [
