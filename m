From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.capstone_4: migrate to pyproject
Date: Mon, 01 Jun 2026 11:16:09 +0000
Message-ID: <526704.patch.31374d01be29@nixpkgs.nixlore.dev>
In-Reply-To: <526704@nixpkgs.nixlore.dev>
References: <526704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526704/commits/31374d01be29da27b78aa4866671409f126e7a85
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/capstone/4.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/capstone/4.nix b/pkgs/development/python-modules/capstone/4.nix
index e11c9ef69952..7f9b57991616 100644
--- a/pkgs/development/python-modules/capstone/4.nix
+++ b/pkgs/development/python-modules/capstone/4.nix
@@ -8,7 +8,7 @@
 }:
 
 buildPythonPackage {
-  format = "setuptools";
+  pyproject = true;
   pname = "capstone";
   inherit (capstone_4) version src;
 
