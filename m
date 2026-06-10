From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dvclive: 3.49.0 -> 3.49.1
Date: Wed, 10 Jun 2026 18:41:21 +0000
Message-ID: <530467.patch.46f79968012f@nixpkgs.nixlore.dev>
In-Reply-To: <530467@nixpkgs.nixlore.dev>
References: <530467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530467/commits/46f79968012f79fb6ebac28db3e7aade0c2986f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvclive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvclive/default.nix b/pkgs/development/python-modules/dvclive/default.nix
index 900434d31081..1e8e9c89f332 100644
--- a/pkgs/development/python-modules/dvclive/default.nix
+++ b/pkgs/development/python-modules/dvclive/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage rec {
   pname = "dvclive";
-  version = "3.49.0";
+  version = "3.49.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iterative";
     repo = "dvclive";
     tag = version;
-    hash = "sha256-jjYglvXPtwPJEp2Qo309QeRLYooUmsDhO1Dc1S3OjQg=";
+    hash = "sha256-dB8V0CYVw8qN67Lykc9vaSWyCEDO7dROX6JrxO1WBv0=";
   };
 
   build-system = [ setuptools-scm ];
