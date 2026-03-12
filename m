From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-stack-client: 0.5.2 -> 0.6.0
Date: Thu, 12 Mar 2026 11:54:20 +0000
Message-ID: <499237.patch.a86fa6e989cd@nixpkgs.nixlore.dev>
In-Reply-To: <499237@nixpkgs.nixlore.dev>
References: <499237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499237/commits/a86fa6e989cd3931ae98e23b22cfdda9fff9a403
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/llamastack/llama-stack-client-python/releases/tag/v0.6.0
---
 .../development/python-modules/llama-stack-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-stack-client/default.nix b/pkgs/development/python-modules/llama-stack-client/default.nix
index fd48c66185cc..f694adb993da 100644
--- a/pkgs/development/python-modules/llama-stack-client/default.nix
+++ b/pkgs/development/python-modules/llama-stack-client/default.nix
@@ -32,13 +32,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-stack-client";
-  version = "0.5.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_stack_client";
     inherit (finalAttrs) version;
-    hash = "sha256-F8G7rZD3aZ2k6zyuJW6II8qk0r6UVRKkXIxviauJnyg=";
+    hash = "sha256-MpCqw23K+9G8C6r5lVIuIDf1cFZnK1oVFq8RKkIQ8+o=";
   };
 
   postPatch = ''
