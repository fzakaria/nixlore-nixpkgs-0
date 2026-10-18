From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.httpx-aiohttp: 0.1.12 -> 0.2.0
Date: Sun, 18 Oct 2026 23:05:56 +0000
Message-ID: <575779.patch.cbc5e3f86015@nixpkgs.nixlore.dev>
In-Reply-To: <575779@nixpkgs.nixlore.dev>
References: <575779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575779/commits/cbc5e3f86015d274f5369e4d4a1dcdd29f58740d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-aiohttp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-aiohttp/default.nix b/pkgs/development/python-modules/httpx-aiohttp/default.nix
index 9295882b144b..973c9b026941 100644
--- a/pkgs/development/python-modules/httpx-aiohttp/default.nix
+++ b/pkgs/development/python-modules/httpx-aiohttp/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "httpx-aiohttp";
-  version = "0.1.12";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "karpetrosyan";
     repo = "httpx-aiohttp";
     tag = version;
-    hash = "sha256-5k/+oEsW2oPN2OM0jXU/+FcsWQLvSdYgM8AuzTU9XrI=";
+    hash = "sha256-STZyNPPeSaeINjylrT6FCdqnP41syBr2ZjZZ7LAUQ0c=";
     fetchSubmodules = true;
   };
 
