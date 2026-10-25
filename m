From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytun: 2.4.1 -> 2.4.2
Date: Sun, 25 Oct 2026 16:47:12 +0000
Message-ID: <578889.patch.8a32948dd56a@nixpkgs.nixlore.dev>
In-Reply-To: <578889@nixpkgs.nixlore.dev>
References: <578889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578889/commits/8a32948dd56ad627942133ad80251d058d411101
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytun/default.nix b/pkgs/development/python-modules/pytun/default.nix
index 4887e33c56bc..de5f268c4e68 100644
--- a/pkgs/development/python-modules/pytun/default.nix
+++ b/pkgs/development/python-modules/pytun/default.nix
@@ -6,14 +6,14 @@
 
 buildPythonPackage rec {
   pname = "pytun";
-  version = "2.4.1";
+  version = "2.4.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     rev = "v${version}";
     owner = "montag451";
     repo = "pytun";
-    hash = "sha256-DZ7CoLi6LPhuc55HF9dtek+/N4A29ecnZn7bk7jweuI=";
+    hash = "sha256-tzz3CJhdTCEzxgkjXBUl0Jt2K6PnDjDMfNdT7naGgOo=";
   };
 
   # Test directory contains examples, not tests.
