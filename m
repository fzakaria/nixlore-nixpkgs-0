From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bracex: 3.0.1 -> 3.2.4
Date: Mon, 06 Jul 2026 05:41:31 +0000
Message-ID: <538875.patch.9bfc33643178@nixpkgs.nixlore.dev>
In-Reply-To: <538875@nixpkgs.nixlore.dev>
References: <538875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538875/commits/9bfc3364317871ad424708409f76b58def0ab951
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bracex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bracex/default.nix b/pkgs/development/python-modules/bracex/default.nix
index e38f73e320ad..1f2bbbc110dd 100644
--- a/pkgs/development/python-modules/bracex/default.nix
+++ b/pkgs/development/python-modules/bracex/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "bracex";
-  version = "3.0.1";
+  version = "3.2.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TjjjI5LkpHgP4V1kS/x8hRQFfPw4YeBgsRgUzoKcJeQ=";
+    hash = "sha256-weZ+tZ+BRF3uFbLFiLfIE1K2l8+9bEkxopQ+prceteo=";
   };
 
   nativeBuildInputs = [ hatchling ];
