From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holidays: 0.104 -> 0.105
Date: Fri, 25 Sep 2026 01:42:15 +0000
Message-ID: <566694.patch.c0d3bb26f2ce@nixpkgs.nixlore.dev>
In-Reply-To: <566694@nixpkgs.nixlore.dev>
References: <566694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566694/commits/c0d3bb26f2cea85b5e1fcfb41b536a4365cf2f6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index d5788c93ba13..70a27bc08f79 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holidays";
-  version = "0.104";
+  version = "0.105";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KnWs8ft4eNM+cZVfXWxlCld8J+ujivMIZikc+AqjNAk=";
+    hash = "sha256-lbnPAHqUvTv6WP/nGGyr0I9Znzk4hU6e0fXPaxLf/0g=";
   };
 
   build-system = [
