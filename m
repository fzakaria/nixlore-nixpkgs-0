From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-aws4auth: 1.3.2 -> 1.4.0
Date: Thu, 15 Oct 2026 07:50:04 +0000
Message-ID: <574335.patch.31494f3baf5c@nixpkgs.nixlore.dev>
In-Reply-To: <574335@nixpkgs.nixlore.dev>
References: <574335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574335/commits/31494f3baf5cee175053394dcaeb1e1020b30fc0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests-aws4auth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests-aws4auth/default.nix b/pkgs/development/python-modules/requests-aws4auth/default.nix
index 1c6cb3c46f17..02e92c962735 100644
--- a/pkgs/development/python-modules/requests-aws4auth/default.nix
+++ b/pkgs/development/python-modules/requests-aws4auth/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "requests-aws4auth";
-  version = "1.3.2";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tedder";
     repo = "requests-aws4auth";
     tag = "v${version}";
-    hash = "sha256-GIbv4/a1ZdcIOemanzDiueLcKg8pUVeIFSAfErIr0HI=";
+    hash = "sha256-+DUWVtaHyMjL1Zl/7Bfzmi45dc7Vqk1EXfu/sCfMZuE=";
   };
 
   build-system = [ setuptools ];
