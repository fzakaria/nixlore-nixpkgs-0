From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp: remove josh from maintainers
Date: Wed, 07 Oct 2026 16:18:37 +0000
Message-ID: <571396.patch.4f5d37fb5442@nixpkgs.nixlore.dev>
In-Reply-To: <571396@nixpkgs.nixlore.dev>
References: <571396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571396/commits/4f5d37fb544223673f0938810b9c37a53ee3ac7a
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index f30eef8a283b..4a6832f12731 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -162,9 +162,6 @@ buildPythonPackage (finalAttrs: {
     description = "Official Python SDK for Model Context Protocol servers and clients";
     homepage = "https://github.com/modelcontextprotocol/python-sdk";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      bryanhonof
-      josh
-    ];
+    maintainers = with lib.maintainers; [ bryanhonof ];
   };
 })
