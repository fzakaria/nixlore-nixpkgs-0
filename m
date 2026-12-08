From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rope: 1.15.2 -> 1.16.0
Date: Tue, 08 Dec 2026 05:49:34 +0000
Message-ID: <599074.patch.1d99032b41c3@nixpkgs.nixlore.dev>
In-Reply-To: <599074@nixpkgs.nixlore.dev>
References: <599074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599074/commits/1d99032b41c3528e36fd7b9f82191aef22f4302f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
index f07308b04ded..ef97d0edaf27 100644
--- a/pkgs/development/python-modules/rope/default.nix
+++ b/pkgs/development/python-modules/rope/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "rope";
-  version = "1.15.2";
+  version = "1.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-rope";
     repo = "rope";
     tag = version;
-    hash = "sha256-v6RnuzyQMlSeeLjnrV5aGX05Mg/Grhu0l7GzmLSwFhM=";
+    hash = "sha256-jM1RA/Te5Wd1eYcZE/nVV7ze1c2IeadjCpcqFDM5Q6w=";
   };
 
   build-system = [ setuptools ];
