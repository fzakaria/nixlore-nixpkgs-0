From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.telethon: 1.41.1 -> 1.42.0
Date: Wed, 21 Jan 2026 17:42:21 +0000
Message-ID: <482364.patch.2b7cd286e7f4@nixpkgs.nixlore.dev>
In-Reply-To: <482364@nixpkgs.nixlore.dev>
References: <482364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482364/commits/2b7cd286e7f4aa108b0d809e441ec7b590207942
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LonamiWebs/Telethon/blob/v1.42.0/readthedocs/misc/changelog.rst

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/telethon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index 1295b1b20e40..56e716ababde 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "telethon";
-  version = "1.41.1";
+  version = "1.42.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LonamiWebs";
     repo = "Telethon";
     tag = "v${version}";
-    hash = "sha256-V38enxg1ZW1zd87xRLr0GHv+t1NK7fwDFxXDqPvCf2U=";
+    hash = "sha256-NMHJkSTGR3/tck0k97EfVN9f85PAWst+EZ6G7Tgrt5s=";
   };
 
   patches = [
