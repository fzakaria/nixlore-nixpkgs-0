From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forbidden: 13.2 -> 13.4
Date: Tue, 23 Sep 2025 07:30:56 +0000
Message-ID: <445435.patch.6d86e38bf55a@nixpkgs.nixlore.dev>
In-Reply-To: <445435@nixpkgs.nixlore.dev>
References: <445435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445435/commits/6d86e38bf55ad78b7cc1dd42df47795658fefd67
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ivan-sincek/forbidden/compare/v13.2...v13.4

Changelog: https://github.com/ivan-sincek/forbidden/releases/tag/v13.4
---
 pkgs/by-name/fo/forbidden/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forbidden/package.nix b/pkgs/by-name/fo/forbidden/package.nix
index 5f3b25083c25..3300b040b094 100644
--- a/pkgs/by-name/fo/forbidden/package.nix
+++ b/pkgs/by-name/fo/forbidden/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "forbidden";
-  version = "13.2";
+  version = "13.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ivan-sincek";
     repo = "forbidden";
     tag = "v${version}";
-    hash = "sha256-DQ8zjiLTgBBoqp8AP5BYULz4KGnVEt8e7bkfYRGWvFw=";
+    hash = "sha256-eOf74JWDzYz73axY9+6bRcSfJAdHMh3H4+cuUojSU4A=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
