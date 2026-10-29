From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] visidata: 3.4 -> 3.5
Date: Thu, 29 Oct 2026 07:03:51 +0000
Message-ID: <580408.patch.3552f161d4c9@nixpkgs.nixlore.dev>
In-Reply-To: <580408@nixpkgs.nixlore.dev>
References: <580408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580408/commits/3552f161d4c97fad14b14188d5d7c83183fa8bfb
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/saulpw/visidata/blob/v3.5/CHANGELOG.md

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/vi/visidata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/visidata/package.nix b/pkgs/by-name/vi/visidata/package.nix
index 871859af4ce4..41fd4c824d98 100644
--- a/pkgs/by-name/vi/visidata/package.nix
+++ b/pkgs/by-name/vi/visidata/package.nix
@@ -15,7 +15,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "visidata";
-  version = "3.4";
+  version = "3.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "saulpw";
     repo = "visidata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h5utXfafQP6uZ7vXQAYXfV26y0qHbk6vulPl6DXbVX4=";
+    hash = "sha256-Lvs8BFgHdr51MCFtTbQVK4iFUwn5b5o/L6rmMGwA5To=";
   };
 
   build-system = with python3Packages; [
