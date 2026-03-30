From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.anyio: 4.12.1 -> 4.13.0
Date: Mon, 30 Mar 2026 13:48:48 +0000
Message-ID: <505008.patch.cf93a1c13d9e@nixpkgs.nixlore.dev>
In-Reply-To: <505008@nixpkgs.nixlore.dev>
References: <505008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505008/commits/cf93a1c13d9eb938959768466cc1e22907b7c23f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/agronholm/anyio/blob/4.13.0/docs/versionhistory.rst
---
 pkgs/development/python-modules/anyio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/anyio/default.nix b/pkgs/development/python-modules/anyio/default.nix
index 84be3d90c8cd..822bc7b0b484 100644
--- a/pkgs/development/python-modules/anyio/default.nix
+++ b/pkgs/development/python-modules/anyio/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "anyio";
-  version = "4.12.1";
+  version = "4.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "agronholm";
     repo = "anyio";
     tag = version;
-    hash = "sha256-7rfQ6mwB2sNKc28ZPMZNgVs7TFgBUBzH6xGXmtfzX9k=";
+    hash = "sha256-W2uR1VwI9u4QIPmbcYp8jDatEdya97NaJwAABlaRHzM=";
   };
 
   build-system = [ setuptools-scm ];
