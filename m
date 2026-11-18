From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/41] python3Packages.langchain-sail: add sarahec as maintainer
Date: Wed, 18 Nov 2026 23:30:11 +0000
Message-ID: <590152.patch.cdeb61668556@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/cdeb6166855639a7de16326a0df950570e52fa23
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-sail/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/langchain-sail/default.nix b/pkgs/development/python-modules/langchain-sail/default.nix
index 425d663345cd..2edda6574746 100644
--- a/pkgs/development/python-modules/langchain-sail/default.nix
+++ b/pkgs/development/python-modules/langchain-sail/default.nix
@@ -59,6 +59,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/lakehq/langchain-sail";
     changelog = "https://github.com/lakehq/langchain-sail/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.davidlghellin ];
+    maintainers = with lib.maintainers; [
+      davidlghellin
+      sarahec
+    ];
   };
 })
