From: "Josef Hofer" <me@jhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.kubernetes: 32.0.1 -> 33.1.0
Date: Wed, 20 Aug 2025 09:22:53 +0000
Message-ID: <435213.patch.bd2b85a85f0e@nixpkgs.nixlore.dev>
In-Reply-To: <435213@nixpkgs.nixlore.dev>
References: <435213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435213/commits/bd2b85a85f0e800094edad3d03afedbc213ed5ee
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kubernetes-client/python/compare/v32.0.1...v33.1.0

Changelog: https://github.com/kubernetes-client/python/releases/tag/v33.1.0
---
 doc/release-notes/rl-2511.section.md                   | 2 ++
 pkgs/development/python-modules/kubernetes/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index a3a411a52d2b..1992f0ca8fbd 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -124,6 +124,8 @@
   recommendation](https://clickhouse.com/docs/faq/operations/production). Users
   can continue to use the `clickhouse-lts` package if desired.
 
+- `python313Packages.kubernetes` was upgraded to v33. See the [upstream changelogs](https://github.com/kubernetes-client/python/blob/release-33.0/CHANGELOG.md) for breaking changes.
+
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/development/python-modules/kubernetes/default.nix b/pkgs/development/python-modules/kubernetes/default.nix
index de99487b2503..7861d5e2ff1b 100644
--- a/pkgs/development/python-modules/kubernetes/default.nix
+++ b/pkgs/development/python-modules/kubernetes/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "kubernetes";
-  version = "32.0.1";
+  version = "33.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "kubernetes-client";
     repo = "python";
     tag = "v${version}";
-    hash = "sha256-pQuo2oLWMmq4dHTqJYL+Z1xg3ZoYp9ZzLDT7jWIsglo=";
+    hash = "sha256-+jL0XS7Y8qOqzZ5DcG/hZFUpj7krJAaA4fgPNSEgIAE=";
   };
 
   build-system = [
