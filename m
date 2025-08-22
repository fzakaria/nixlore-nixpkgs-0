From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymarshal: 2.2.0 -> 2.2.1
Date: Fri, 22 Aug 2025 08:34:46 +0000
Message-ID: <435822.patch.b71424077a37@nixpkgs.nixlore.dev>
In-Reply-To: <435822@nixpkgs.nixlore.dev>
References: <435822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435822/commits/b71424077a37f4d58ccb3f09076507872b9ae39f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymarshal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymarshal/default.nix b/pkgs/development/python-modules/pymarshal/default.nix
index 1f10fedbf734..95acb47df0c0 100644
--- a/pkgs/development/python-modules/pymarshal/default.nix
+++ b/pkgs/development/python-modules/pymarshal/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pymarshal";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stargateaudio";
     repo = "pymarshal";
     rev = version;
-    hash = "sha256-Ds8JV2mtLRcKXBvPs84Hdj3MxxqpeV5muKCSlAFCj1A=";
+    hash = "sha256-o+eWa3XFDFn+fyVxWOI9LbKqBUVsYR8O7J4sFbSGvEg=";
   };
 
   postPatch = ''
