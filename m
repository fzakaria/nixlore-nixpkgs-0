From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/52] beanhub-cli: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:55 +0000
Message-ID: <514227.patch.aa4f750c7291@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/aa4f750c7291c1799bad65c328750fa346eb7cab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ccfb8f743b8..f2975686caf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10825,7 +10825,7 @@ with pkgs;
 
   beancount-black = with python3Packages; toPythonApplication beancount-black;
 
-  beanhub-cli = with python3.pkgs; toPythonApplication beanhub-cli;
+  beanhub-cli = with python3Packages; toPythonApplication beanhub-cli;
 
   bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
 
