From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pystrich: 0.20 -> 0.21
Date: Fri, 13 Nov 2026 23:50:20 +0000
Message-ID: <587896.patch.7ee61dab22df@nixpkgs.nixlore.dev>
In-Reply-To: <587896@nixpkgs.nixlore.dev>
References: <587896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587896/commits/7ee61dab22df8468b322bcf64220e52babe046d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pystrich/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pystrich/default.nix b/pkgs/development/python-modules/pystrich/default.nix
index 5f8b74cd16db..8b7da27f7652 100644
--- a/pkgs/development/python-modules/pystrich/default.nix
+++ b/pkgs/development/python-modules/pystrich/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pystrich";
-  version = "0.20";
+  version = "0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mmulqueen";
     repo = "pyStrich";
     tag = version;
-    hash = "sha256-08IKFJfcK0I+phUejUY7FHh2a7efR+UKrj+tsKEwSJ4=";
+    hash = "sha256-14EedgmrqqXdP9DY+xW/VBz63KW3560t/Ugm1vadnLk=";
   };
 
   build-system = [ hatchling ];
