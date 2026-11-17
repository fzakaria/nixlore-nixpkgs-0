From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.psycopg: 3.3.6 -> 3.3.8
Date: Tue, 17 Nov 2026 09:43:02 +0000
Message-ID: <589427.patch.d82c7e1d646f@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/d82c7e1d646f429c59afdd7d717668f34df471f5
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/psycopg/psycopg/blob/3.3.8/docs/news.rst#current-release
---
 pkgs/development/python-modules/psycopg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
index 201f22feeb8b..7cd12a16d225 100644
--- a/pkgs/development/python-modules/psycopg/default.nix
+++ b/pkgs/development/python-modules/psycopg/default.nix
@@ -34,14 +34,14 @@
 
 let
   pname = "psycopg";
-  version = "3.3.6";
+  version = "3.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psycopg";
     repo = "psycopg";
     tag = version;
-    hash = "sha256-Pv13vV1x4wNQxm+KNdpCMaikCwGb/bAW3ZpT0xlD1uY=";
+    hash = "sha256-Y1qSWMNXkvJBOVhRtRXBwHe+Jzyx/NiO1nnUKR0Hygw=";
   };
 
   patches = [
