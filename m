From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.litellm: add litellm-proxy-extras
Date: Thu, 01 Oct 2026 00:47:56 +0000
Message-ID: <568832.patch.10b26007398d@nixpkgs.nixlore.dev>
In-Reply-To: <568832@nixpkgs.nixlore.dev>
References: <568832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568832/commits/10b26007398d355def8e17ebfe99bd9a77e89be8
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/python-modules/litellm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index fdd1cb8a8f42..3659177d05b4 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -35,6 +35,7 @@
   jinja2,
   jsonschema,
   langfuse,
+  litellm-proxy-extras,
   llm-sandbox,
   mcp,
   openai,
@@ -150,7 +151,7 @@ buildPythonPackage (finalAttrs: {
       httpx2
       inquirerpy
       # FIXME package litellm-enterprise
-      # FIXME package litellm-proxy-extras
+      litellm-proxy-extras
       mcp
       orjson
       polars
