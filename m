From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textlsp: 0.3.2 -> 0.4.0
Date: Sun, 04 Jan 2026 10:29:44 +0000
Message-ID: <476817.patch.c41faf21013e@nixpkgs.nixlore.dev>
In-Reply-To: <476817@nixpkgs.nixlore.dev>
References: <476817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476817/commits/c41faf21013eb4085dce8c5123241dc56033cece
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textlsp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/textlsp/package.nix b/pkgs/by-name/te/textlsp/package.nix
index 85fc03856816..9410c148749a 100644
--- a/pkgs/by-name/te/textlsp/package.nix
+++ b/pkgs/by-name/te/textlsp/package.nix
@@ -5,14 +5,14 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "textlsp";
-  version = "0.3.2";
+  version = "0.4.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "hangyav";
     repo = "textLSP";
     tag = "v${version}";
-    hash = "sha256-Z1ozkS6zo/h0j0AU5K+Ri/ml8KqCjdEcQKpFtNER4Hk=";
+    hash = "sha256-euzihVBwpCgLD74SDOPD5P3X3vhEIBd4pP5EyVhPccQ=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
