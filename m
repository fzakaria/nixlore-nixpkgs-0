From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multiaddr: 0.0.11 -> 0.2.0
Date: Tue, 21 Jul 2026 00:48:26 +0000
Message-ID: <544025.patch.ddea021c67c9@nixpkgs.nixlore.dev>
In-Reply-To: <544025@nixpkgs.nixlore.dev>
References: <544025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544025/commits/ddea021c67c923b8fa52f3f14ddc7a1cca7692a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multiaddr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multiaddr/default.nix b/pkgs/development/python-modules/multiaddr/default.nix
index 7f9849778956..514e669c0116 100644
--- a/pkgs/development/python-modules/multiaddr/default.nix
+++ b/pkgs/development/python-modules/multiaddr/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "multiaddr";
-  version = "0.0.11";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "multiformats";
     repo = "py-multiaddr";
     tag = "v${version}";
-    hash = "sha256-mlHcuLVtczp3APXJFkWbjeY7xU39eFERa8hhiOEwBSU=";
+    hash = "sha256-F9qklMQ3YWJUYnnHNV4Hdmu0UDnWZtdKYHGhFvf2gtI=";
   };
 
   build-system = [ setuptools ];
