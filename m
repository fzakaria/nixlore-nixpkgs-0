From: "Soner Sayakci" <github@shyim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shopware-cli: add maltejanz as maintainer
Date: Fri, 23 Oct 2026 09:49:26 +0000
Message-ID: <577736.patch.6fa7c80b4e83@nixpkgs.nixlore.dev>
In-Reply-To: <577736@nixpkgs.nixlore.dev>
References: <577736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577736/commits/6fa7c80b4e83403692cc5106d7663bd0af99c161
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sh/shopware-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shopware-cli/package.nix b/pkgs/by-name/sh/shopware-cli/package.nix
index 9a430ed5151d..d7579c7a962c 100644
--- a/pkgs/by-name/sh/shopware-cli/package.nix
+++ b/pkgs/by-name/sh/shopware-cli/package.nix
@@ -56,6 +56,9 @@ buildGo127Module (finalAttrs: {
     homepage = "https://github.com/shopware/shopware-cli";
     changelog = "https://github.com/shopware/shopware-cli/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ shyim ];
+    maintainers = with lib.maintainers; [
+      shyim
+      maltejanz
+    ];
   };
 })
