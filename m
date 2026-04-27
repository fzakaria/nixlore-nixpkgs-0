From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.mitmproxy: 12.2.1 -> 12.2.2
Date: Mon, 27 Apr 2026 09:54:29 +0000
Message-ID: <513966.patch.0b1961244cf6@nixpkgs.nixlore.dev>
In-Reply-To: <513966@nixpkgs.nixlore.dev>
References: <513966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513966/commits/0b1961244cf6c2632938d45899449cdc7172de28
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb7936cd656c92a64e40cde52f26f84a1b71eb78)
---
 pkgs/development/python-modules/mitmproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 018ac6209de4..db34dd50f302 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "12.2.1";
+  version = "12.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-z3JJOql4JacXSeo6dRbKOaL+kLlSnpKQkeXzZdzLQJo=";
+    hash = "sha256-WhWXybzBuI7hB54TuqxOmOoHUUIqf0uiC8+KDbvbqgA=";
   };
 
   pythonRelaxDeps = [
