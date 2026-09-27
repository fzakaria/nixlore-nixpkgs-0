From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.pydantic-ai-slim: fix homepage link
Date: Sun, 27 Sep 2026 22:39:45 +0000
Message-ID: <567683.patch.46a41a5cb7de@nixpkgs.nixlore.dev>
In-Reply-To: <567683@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683/commits/46a41a5cb7de592aa92f89b1ae2c779c154e85f3
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-ai-slim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-ai-slim/default.nix b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
index 0739dfa1cabe..01e4fd58c2c0 100644
--- a/pkgs/development/python-modules/pydantic-ai-slim/default.nix
+++ b/pkgs/development/python-modules/pydantic-ai-slim/default.nix
@@ -73,7 +73,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     changelog = "https://github.com/pydantic/pydantic-ai/releases/tag/${finalAttrs.src.tag}";
     description = "GenAI Agent Framework, the Pydantic way";
-    homepage = "https://github.com/pydantic/pydantic-ai";
+    homepage = "https://github.com/pydantic/pydantic-ai/tree/main/pydantic_ai_slim";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
