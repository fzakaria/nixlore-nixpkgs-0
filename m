From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devpi-client: 7.2.1 -> 7.4.0
Date: Fri, 08 May 2026 04:03:30 +0000
Message-ID: <517910.patch.d14fbb5b2063@nixpkgs.nixlore.dev>
In-Reply-To: <517910@nixpkgs.nixlore.dev>
References: <517910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517910/commits/d14fbb5b2063672fd778561af19383b29320c469
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devpi-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 2b4b2e052dbd..d365417e24ba 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -11,14 +11,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "devpi-client";
-  version = "7.2.1";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi";
     tag = "client-${finalAttrs.version}";
-    hash = "sha256-rAku3oHcmzFNA/MP/64382gCTgqopwjjy4S4HTEFZiY=";
+    hash = "sha256-B4a5tE828/IUb7tQYPDzXkzyVTYcILqjy8mKsaFeZTI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
