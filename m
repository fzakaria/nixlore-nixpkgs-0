From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.svcs: 25.1.0 -> 26.2.0
Date: Sun, 30 Aug 2026 16:21:54 +0000
Message-ID: <558097.patch.967f916127b2@nixpkgs.nixlore.dev>
In-Reply-To: <558097@nixpkgs.nixlore.dev>
References: <558097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558097/commits/967f916127b27061940e44bf9865fc0ec9a29cad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/svcs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/svcs/default.nix b/pkgs/development/python-modules/svcs/default.nix
index 367129a4fadb..d6e622ab3af0 100644
--- a/pkgs/development/python-modules/svcs/default.nix
+++ b/pkgs/development/python-modules/svcs/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "svcs";
-  version = "25.1.0";
+  version = "26.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hynek";
     repo = "svcs";
     tag = version;
-    hash = "sha256-dDPmOKGifAGmAH3TD0NzJvR8lUB5qDWbxIwzHtNeF+4=";
+    hash = "sha256-GgfuCZ1LvcPD3p9/YSrUUXZHS86GTMjLwmXivYmwgCQ=";
   };
 
   build-system = [
