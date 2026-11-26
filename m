From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: 3.22.10 -> 3.22.14
Date: Thu, 26 Nov 2026 04:48:25 +0000
Message-ID: <593436.patch.67c8df1cffff@nixpkgs.nixlore.dev>
In-Reply-To: <593436@nixpkgs.nixlore.dev>
References: <593436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593436/commits/67c8df1cffffba58ddfabe39cb054f880d033def
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 48363fd1a020..e4c6a5398c6f 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flexget";
-  version = "3.22.10";
+  version = "3.22.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Flexget";
     repo = "Flexget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wb1daHhVsvQf0UvdRPfkkVWUciAZzPOpuVPTLw124IU=";
+    hash = "sha256-zWEYO4F2NScFh7U8ybXb0oStW0GPVPjqQ6a7nRhSxEM=";
   };
 
   pythonRelaxDeps = true;
