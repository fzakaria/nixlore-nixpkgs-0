From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python3Packages.wled: 1.1.0 -> 1.1.1
Date: Sat, 10 Oct 2026 16:53:40 +0000
Message-ID: <572549.patch.3c33d7e1e8a4@nixpkgs.nixlore.dev>
In-Reply-To: <572549@nixpkgs.nixlore.dev>
References: <572549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572549/commits/3c33d7e1e8a4b50e2176615df150d1220bebe1e6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/frenck/python-wled/releases/tag/v1.1.1
---
 pkgs/development/python-modules/wled/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wled/default.nix b/pkgs/development/python-modules/wled/default.nix
index 7015b965fc85..52f672c54d18 100644
--- a/pkgs/development/python-modules/wled/default.nix
+++ b/pkgs/development/python-modules/wled/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wled";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-wled";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YUe0ERXifYAOXS4snPQkYUw+ONU6WmS3UvSMhPWZOZM=";
+    hash = "sha256-0NedIhKfVusIOyh3wSPulR1KI6nFxb/lVzBUaomr/VA=";
   };
 
   postPatch = ''
