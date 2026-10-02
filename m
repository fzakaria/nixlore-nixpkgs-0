From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cli50: 8.0.1 -> 8.0.3
Date: Fri, 02 Oct 2026 00:09:08 +0000
Message-ID: <569243.patch.3d64cad7d00b@nixpkgs.nixlore.dev>
In-Reply-To: <569243@nixpkgs.nixlore.dev>
References: <569243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569243/commits/3d64cad7d00bd29e033bcfe662c1ecde3a40ab83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cli50/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cli50/package.nix b/pkgs/by-name/cl/cli50/package.nix
index ba875757db30..447469f53411 100644
--- a/pkgs/by-name/cl/cli50/package.nix
+++ b/pkgs/by-name/cl/cli50/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cli50";
-  version = "8.0.1";
+  version = "8.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cs50";
     repo = "cli50";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0gu31NPql8pFPN4jFbPwYkQmF/rbrAai6EY1ZVfXLew=";
+    hash = "sha256-+9XYKGkc0/c4EtJn3nKsrWTmNyrAH63JFPx+w/gb6lI=";
   };
 
   build-system = [
