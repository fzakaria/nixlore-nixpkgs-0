From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.claude-agent-sdk: add dependency on sniffio
Date: Tue, 16 Jun 2026 12:49:40 +0000
Message-ID: <532319.patch.b8808c3da9b3@nixpkgs.nixlore.dev>
In-Reply-To: <532319@nixpkgs.nixlore.dev>
References: <532319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532319/commits/b8808c3da9b30406a888b18735230f75e7378a79
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added in v0.1.67 (https://github.com/anthropics/claude-agent-sdk-python/commit/62c8bfd0e50b309ec520ee57b4ad8f03cb6a69ee)
---
 pkgs/development/python-modules/claude-agent-sdk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/claude-agent-sdk/default.nix b/pkgs/development/python-modules/claude-agent-sdk/default.nix
index c24b84006289..747d6db55ca5 100644
--- a/pkgs/development/python-modules/claude-agent-sdk/default.nix
+++ b/pkgs/development/python-modules/claude-agent-sdk/default.nix
@@ -8,6 +8,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  sniffio,
   typing-extensions,
 }:
 
@@ -28,6 +29,7 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     anyio
     mcp
+    sniffio
     typing-extensions
   ];
 
