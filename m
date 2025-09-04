From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/53] python3Packages.urlmatch: 1.0.0 -> 1.0.1
Date: Thu, 04 Sep 2025 14:04:15 +0000
Message-ID: <440176.patch.db4ac36a25f0@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/db4ac36a25f07f496fcbca99f517866435bee1c3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jessepollak/urlmatch/releases/tag/v1.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/urlmatch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urlmatch/default.nix b/pkgs/development/python-modules/urlmatch/default.nix
index f1c38bc6e4ef..be2bf4692a71 100644
--- a/pkgs/development/python-modules/urlmatch/default.nix
+++ b/pkgs/development/python-modules/urlmatch/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "urlmatch";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jessepollak";
     repo = "urlmatch";
     tag = "v${version}";
-    hash = "sha256-vNt3SdIIno1XPO9zrTHXw6YSrE1oOWdkN3fszQnR8I0=";
+    hash = "sha256-01QkkdtSDBB3s+F7lC/0kZ+r1jxd/S7QA8LkweG9SZI=";
   };
 
   build-system = [
