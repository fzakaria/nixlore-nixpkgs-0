From: "Lucas" <keyruu@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mcp_1: 1.29.0 -> 1.30.0
Date: Tue, 08 Dec 2026 15:03:12 +0000
Message-ID: <599374.patch.f61e2dc03f51@nixpkgs.nixlore.dev>
In-Reply-To: <599374@nixpkgs.nixlore.dev>
References: <599374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599374/commits/f61e2dc03f51742d11ccd449bc85660ed471b775
X-GitHub-Login: Keyruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mcp-proxy 0.13.3 requires mcp>=1.30 for the redirect and request-body
protections that fix CVE-2026-144950.

https://github.com/modelcontextprotocol/python-sdk/releases/tag/v1.30.0

Assisted-by: Pi (deepseek-v4.1-flash)
---
 pkgs/development/python-modules/mcp/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/1.nix b/pkgs/development/python-modules/mcp/1.nix
index a168b6cc90c4..3e3e7fc3e945 100644
--- a/pkgs/development/python-modules/mcp/1.nix
+++ b/pkgs/development/python-modules/mcp/1.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mcp";
-  version = "1.29.0";
+  version = "1.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "modelcontextprotocol";
     repo = "python-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lRlj5RT/R5zrYL5XpdQR2l9t99G94WTsubN0gSQekMc=";
+    hash = "sha256-EkmTqsK+vBJcURuwFkhtNJMFgtzgw/7Cd+Fpav4P/ko=";
   };
 
   # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
