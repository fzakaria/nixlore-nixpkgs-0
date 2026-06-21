From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desync: add matshch to maintainers
Date: Sun, 21 Jun 2026 00:50:53 +0000
Message-ID: <533781.patch.28de615f45d1@nixpkgs.nixlore.dev>
In-Reply-To: <533781@nixpkgs.nixlore.dev>
References: <533781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533781/commits/28de615f45d1cff9165ebe010ee6710d1acf45e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ade855afcbc63f0f4b27015d88ec3fe6328a77c)
---
 pkgs/by-name/de/desync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 157861086c96..67233b311071 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -62,6 +62,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/folbricht/desync";
     changelog = "https://github.com/folbricht/desync/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ chaduffy ];
+    maintainers = with lib.maintainers; [
+      chaduffy
+      matshch
+    ];
   };
 })
