From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.siphash24: 1.7 -> 1.8
Date: Wed, 10 Sep 2025 04:12:47 +0000
Message-ID: <441666.patch.190e4f38c823@nixpkgs.nixlore.dev>
In-Reply-To: <441666@nixpkgs.nixlore.dev>
References: <441666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441666/commits/190e4f38c823534157b4e566cc117275770cbd70
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/siphash24/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/siphash24/default.nix b/pkgs/development/python-modules/siphash24/default.nix
index f7255c9aa387..032ed020799f 100644
--- a/pkgs/development/python-modules/siphash24/default.nix
+++ b/pkgs/development/python-modules/siphash24/default.nix
@@ -11,7 +11,7 @@
 }:
 
 buildPythonPackage rec {
-  version = "1.7";
+  version = "1.8";
   pname = "siphash24";
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "dnicolodi";
     repo = "python-siphash24";
     tag = "v${version}";
-    hash = "sha256-/7XrRD4e7jLTUY/8mBbJ4dSo5P6pj8GRpSreIOZpKp0=";
+    hash = "sha256-51LgmB30MDTBRoZttIESopWMdrozvLFwlxYELmqu5UQ=";
   };
 
   nativeBuildInputs = [ pkg-config ];
