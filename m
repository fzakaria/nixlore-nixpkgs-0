From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pywhisker: 0.1.0-unstable-2025-09-16 -> 1.0.0
Date: Sat, 07 Feb 2026 12:57:34 +0000
Message-ID: <487953.patch.de091ab00104@nixpkgs.nixlore.dev>
In-Reply-To: <487953@nixpkgs.nixlore.dev>
References: <487953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487953/commits/de091ab00104c41e03b58e2b70a387ba91ecf060
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywhisker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pywhisker/package.nix b/pkgs/by-name/py/pywhisker/package.nix
index afcee1978bfb..f9055b1364e4 100644
--- a/pkgs/by-name/py/pywhisker/package.nix
+++ b/pkgs/by-name/py/pywhisker/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "pywhisker";
-  version = "0.1.0-unstable-2025-09-16";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
