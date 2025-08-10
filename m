From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.cohere: drop duplicated attribute `pythonRelaxDeps`
Date: Sun, 10 Aug 2025 10:36:46 +0000
Message-ID: <432489.patch.6cfd122daeaf@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489/commits/6cfd122daeaf7ea118e15f00678a3cc5b440cb11
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One was merged to the main branch and the other to staging-next via:

- https://github.com/NixOS/nixpkgs/commit/caf7e71f074b95d27d0aff1dd323677361f6e342 (2025-08-09)
- https://github.com/NixOS/nixpkgs/commit/01c4d563f15356264eaae33bfd21bbe6dd4fb120 (2025-08-13)
---
 pkgs/development/python-modules/cohere/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index f2fac259b798..c52d74cb73af 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -30,8 +30,6 @@ buildPythonPackage rec {
     hash = "sha256-spnkDzkPAjf/4vG7bB4d9RBc3tES+Va4wzmFJFA2/NI=";
   };
 
-  pythonRelaxDeps = [ "httpx-sse" ];
-
   build-system = [ poetry-core ];
 
   dependencies = [
