From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inventree: rm coverage
Date: Mon, 18 May 2026 08:52:01 +0000
Message-ID: <521499.patch.cae807ae6fd5@nixpkgs.nixlore.dev>
In-Reply-To: <521499@nixpkgs.nixlore.dev>
References: <521499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521499/commits/cae807ae6fd55b51b34064a576f15ad39e3c1767
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inventree/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 57a818f874d8..3b540f7fce5f 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -283,7 +283,6 @@ python3Packages.buildPythonApplication rec {
     pytest-django
     pytest-env
     invoke
-    coverage
     pdfminer-six
     tblib
     pytest
