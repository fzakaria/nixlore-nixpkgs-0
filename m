From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rope: 1.15.0 -> 1.15.2
Date: Mon, 16 Nov 2026 19:34:29 +0000
Message-ID: <589137.patch.1b6090c159ef@nixpkgs.nixlore.dev>
In-Reply-To: <589137@nixpkgs.nixlore.dev>
References: <589137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589137/commits/1b6090c159ef091dc1d15eebbe677d50a6d12c5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
index bbc9eed4bc6f..f07308b04ded 100644
--- a/pkgs/development/python-modules/rope/default.nix
+++ b/pkgs/development/python-modules/rope/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "rope";
-  version = "1.15.0";
+  version = "1.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-rope";
     repo = "rope";
     tag = version;
-    hash = "sha256-gKoLfEjYmXEWrST4PuzpTx5m63LJh49/OMoop6p3drk=";
+    hash = "sha256-v6RnuzyQMlSeeLjnrV5aGX05Mg/Grhu0l7GzmLSwFhM=";
   };
 
   build-system = [ setuptools ];
