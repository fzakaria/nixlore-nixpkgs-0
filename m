From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gradio-client: 0.10.1 -> 0.11.0
Date: Wed, 23 Jul 2025 21:22:17 +0000
Message-ID: <427872.patch.99290008d18e@nixpkgs.nixlore.dev>
In-Reply-To: <427872@nixpkgs.nixlore.dev>
References: <427872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427872/commits/99290008d18e4af77911867429af056a57c02880
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gradio-app/gradio/releases/tag/gradio_client%401.11.0
---
 pkgs/development/python-modules/gradio/client.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index 222dd15797af..226084ae04a7 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "gradio-client";
-  version = "1.10.1";
+  version = "1.11.0";
   pyproject = true;
 
   # no tests on pypi
@@ -41,7 +41,7 @@ buildPythonPackage rec {
     # not to be confused with @gradio/client@${version}
     tag = "gradio_client@${version}";
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-jIJkJvXy4mKQN0gVb4nm3hCzgk9qofBrXc3Tws2n2qw=";
+    hash = "sha256-dj8hJPXUBbFG9awP3o0vgyPt+gcCgzKKEQTEHkrEimA=";
   };
 
   sourceRoot = "${src.name}/client/python";
