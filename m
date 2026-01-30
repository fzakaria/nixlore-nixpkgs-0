From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyradio: 0.9.3.11.22 -> 0.9.3.11.25
Date: Fri, 30 Jan 2026 18:12:03 +0000
Message-ID: <485420.patch.b0708ddc66ff@nixpkgs.nixlore.dev>
In-Reply-To: <485420@nixpkgs.nixlore.dev>
References: <485420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485420/commits/b0708ddc66ffaaca11da0fef84e86f949800665d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coderholic/pyradio/compare/0.9.3.11.22...0.9.3.11.25

Changelog: https://github.com/coderholic/pyradio/releases/tag/0.9.3.11.25
(cherry picked from commit adcadd12517bed73488818560c1505882fd6ed80)
---
 pkgs/by-name/py/pyradio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyradio/package.nix b/pkgs/by-name/py/pyradio/package.nix
index 01d038ea440f..1336a849cd8c 100644
--- a/pkgs/by-name/py/pyradio/package.nix
+++ b/pkgs/by-name/py/pyradio/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pyradio";
-  version = "0.9.3.11.22";
+  version = "0.9.3.11.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "coderholic";
     repo = "pyradio";
     tag = version;
-    hash = "sha256-JUVlaKKprgnGiZzZ0J6VSePrSdCWuWQzhuTTiCeB12U=";
+    hash = "sha256-+0anoFhbADIMAMBQUqDfI7liui+7sDgUtG9+ZwFg+nI=";
   };
 
   nativeBuildInputs = [
