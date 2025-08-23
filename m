From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urlmatch: 1.0.0 -> 1.0.1
Date: Sat, 23 Aug 2025 09:12:44 +0000
Message-ID: <436133.patch.d0ea5cf017c5@nixpkgs.nixlore.dev>
In-Reply-To: <436133@nixpkgs.nixlore.dev>
References: <436133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436133/commits/d0ea5cf017c594d375918a86e09f573406d0532f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
