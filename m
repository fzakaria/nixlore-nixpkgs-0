From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bubop: 0.2.3 -> 0.2.4a0
Date: Fri, 08 May 2026 04:05:09 +0000
Message-ID: <517911.patch.0cc83b183484@nixpkgs.nixlore.dev>
In-Reply-To: <517911@nixpkgs.nixlore.dev>
References: <517911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517911/commits/0cc83b183484e15f60ebf81aa1e6fc4a393ece13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bubop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bubop/default.nix b/pkgs/development/python-modules/bubop/default.nix
index 9681842fb28a..8a7c2e514086 100644
--- a/pkgs/development/python-modules/bubop/default.nix
+++ b/pkgs/development/python-modules/bubop/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "bubop";
-  version = "0.2.3";
+  version = "0.2.4a0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bergercookie";
     repo = "bubop";
     tag = "v${version}";
-    hash = "sha256-NXA3UDOkCoj4dm3UO/X0w2Mpx4bw3yFO6oyOzsPgtrU=";
+    hash = "sha256-KHK84jDNPqp7lHs35Vo4jidNb5fqI3FVglGUHb2jq2g=";
   };
 
   postPatch = ''
