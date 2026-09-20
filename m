From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fnllm: add numpy as optional dependency
Date: Sun, 20 Sep 2026 11:18:13 +0000
Message-ID: <565210.patch.c992f040fe27@nixpkgs.nixlore.dev>
In-Reply-To: <565210@nixpkgs.nixlore.dev>
References: <565210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565210/commits/c992f040fe27599e7ebc76687e571db04ddf1bff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fnllm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fnllm/default.nix b/pkgs/development/python-modules/fnllm/default.nix
index 3d4ddba7fde9..d8d371774008 100644
--- a/pkgs/development/python-modules/fnllm/default.nix
+++ b/pkgs/development/python-modules/fnllm/default.nix
@@ -8,6 +8,7 @@
   hatchling,
   httpx,
   json-repair,
+  numpy,
   openai,
   polyfactory,
   pydantic,
@@ -48,6 +49,7 @@ buildPythonPackage (finalAttrs: {
       azure-identity
       azure-storage-blob
     ];
+    numpy = [ numpy ];
     openai = [
       openai
       tiktoken
