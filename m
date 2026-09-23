From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysenz: 1.0.2 -> 1.1.2
Date: Wed, 23 Sep 2026 09:12:28 +0000
Message-ID: <566123.patch.1f0a9d890a9e@nixpkgs.nixlore.dev>
In-Reply-To: <566123@nixpkgs.nixlore.dev>
References: <566123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566123/commits/1f0a9d890a9e73e1bdefc1b47165d363eaf6dc6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysenz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysenz/default.nix b/pkgs/development/python-modules/pysenz/default.nix
index 7b6729592a3a..dde6b1e34206 100644
--- a/pkgs/development/python-modules/pysenz/default.nix
+++ b/pkgs/development/python-modules/pysenz/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pysenz";
-  version = "1.0.2";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nordicopen";
     repo = "pysenz";
     tag = "v${version}";
-    hash = "sha256-gS9dsGQ8waOlUbHWHiJbQrvh4RdFb4SNEH4J4TbT2x8=";
+    hash = "sha256-jUOIapzoDjfX6nVX4Dcc356uRnQNEu2OQIcm4D3ceh8=";
   };
 
   build-system = [ setuptools ];
