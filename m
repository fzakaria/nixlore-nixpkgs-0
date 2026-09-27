From: =?utf-8?q?Ga=C3=ABl_James?= <gael.james@aisin-europe.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pydantic-graph: fix homepage link
Date: Sun, 27 Sep 2026 22:39:46 +0000
Message-ID: <567683.patch.4feed5f89a68@nixpkgs.nixlore.dev>
In-Reply-To: <567683@nixpkgs.nixlore.dev>
References: <567683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567683/commits/4feed5f89a682413613279e266c5a1f74634167f
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-graph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pydantic-graph/default.nix b/pkgs/development/python-modules/pydantic-graph/default.nix
index 76f036f8a3e4..d58f0bcbf304 100644
--- a/pkgs/development/python-modules/pydantic-graph/default.nix
+++ b/pkgs/development/python-modules/pydantic-graph/default.nix
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     changelog = "https://github.com/pydantic/pydantic-ai/releases/tag/${finalAttrs.src.tag}";
     description = "GenAI Agent Framework, the Pydantic way";
-    homepage = "https://github.com/pydantic/pydantic-ai";
+    homepage = "https://github.com/pydantic/pydantic-ai/tree/main/pydantic_graph";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
   };
