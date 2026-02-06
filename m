From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.llm-anthropic: add sarahec as maintainer
Date: Fri, 06 Feb 2026 03:05:53 +0000
Message-ID: <487509.patch.1b5f7dd8e039@nixpkgs.nixlore.dev>
In-Reply-To: <487509@nixpkgs.nixlore.dev>
References: <487509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487509/commits/1b5f7dd8e0396c5474e3783572701576df55974d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-anthropic/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index d508e74210ff..503e61ad99fd 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -60,6 +60,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/simonw/llm-anthropic";
     changelog = "https://github.com/simonw/llm-anthropic/releases/tag/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ aos ];
+    maintainers = with lib.maintainers; [
+      aos
+      sarahec
+    ];
   };
 })
