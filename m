From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pynslookup: 1.8.1 -> 1.9.0
Date: Tue, 05 May 2026 20:24:45 +0000
Message-ID: <517016.patch.80306990c928@nixpkgs.nixlore.dev>
In-Reply-To: <517016@nixpkgs.nixlore.dev>
References: <517016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517016/commits/80306990c92814b1aa0094e92b5a68490d29f6a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynslookup/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynslookup/default.nix b/pkgs/development/python-modules/pynslookup/default.nix
index 2c80c3eaabb0..63ec5fc47111 100644
--- a/pkgs/development/python-modules/pynslookup/default.nix
+++ b/pkgs/development/python-modules/pynslookup/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pynslookup";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wesinator";
     repo = "pynslookup";
     tag = "v${version}";
-    hash = "sha256-cb8oyI8D8SzBP+tm1jGPPshJYhPegYOH0RwIH03/K/A=";
+    hash = "sha256-GdI5Jg/+HjdtbzpLa28z/ZUGPJL9vEbJ+Jd4HP4pQCY=";
   };
 
   build-system = [ setuptools ];
