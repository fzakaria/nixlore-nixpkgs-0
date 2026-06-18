From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pysptk: enable __structuredAttrs
Date: Thu, 18 Jun 2026 13:41:02 +0000
Message-ID: <532986.patch.bdd40b55e99c@nixpkgs.nixlore.dev>
In-Reply-To: <532986@nixpkgs.nixlore.dev>
References: <532986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532986/commits/bdd40b55e99ca1e5b1ca94ec892740f1d90c963d
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysptk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysptk/default.nix b/pkgs/development/python-modules/pysptk/default.nix
index c1a609a294fc..c8d0b410e822 100644
--- a/pkgs/development/python-modules/pysptk/default.nix
+++ b/pkgs/development/python-modules/pysptk/default.nix
@@ -15,6 +15,8 @@ buildPythonPackage (finalAttrs: {
   version = "1.0.1";
   format = "setuptools";
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     inherit (finalAttrs) version;
     pname = "pysptk";
