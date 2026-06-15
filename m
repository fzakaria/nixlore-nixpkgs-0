From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] foks: add phanirithvij as maintainer
Date: Mon, 15 Jun 2026 06:22:02 +0000
Message-ID: <531897.patch.05337c5315d0@nixpkgs.nixlore.dev>
In-Reply-To: <531897@nixpkgs.nixlore.dev>
References: <531897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531897/commits/05337c5315d01b86e0d4fa4c7723b189018b40ba
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/fo/foks/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
index bfbab868b3d6..e2fc73f21d2b 100644
--- a/pkgs/by-name/fo/foks/package.nix
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -74,7 +74,10 @@ buildGoModule (finalAttrs: {
     downloadPage = "https://github.com/foks-proj/go-foks";
     changelog = "https://github.com/foks-proj/go-foks/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ poptart ];
+    maintainers = with lib.maintainers; [
+      poptart
+      phanirithvij
+    ];
     mainProgram = pname;
   };
 })
