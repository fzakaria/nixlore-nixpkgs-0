From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.simpleeval: 1.0.4 -> 1.0.7
Date: Fri, 20 Mar 2026 02:15:42 +0000
Message-ID: <501503.patch.0f3602fdf623@nixpkgs.nixlore.dev>
In-Reply-To: <501503@nixpkgs.nixlore.dev>
References: <501503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501503/commits/0f3602fdf6233b4ea8dde80eda09b17ed7da21a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simpleeval/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simpleeval/default.nix b/pkgs/development/python-modules/simpleeval/default.nix
index 9fee9521347a..a04302f4dfb4 100644
--- a/pkgs/development/python-modules/simpleeval/default.nix
+++ b/pkgs/development/python-modules/simpleeval/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "simpleeval";
-  version = "1.0.4";
+  version = "1.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "danthedeckie";
     repo = "simpleeval";
     tag = version;
-    hash = "sha256-+YSPRaX4kulUgPeKspCvJn29iFTfrPTbmWi6pSe7LSw=";
+    hash = "sha256-w3Ukb1W5DV9LVcV4IyraBsaFjOgoOoxzQ62N3BBxk1M=";
   };
 
   build-system = [ hatchling ];
