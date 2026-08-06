From: "Tim Schubert" <dadada@dadada.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strictdoc: add dadada as to maintainers
Date: Thu, 06 Aug 2026 13:01:50 +0000
Message-ID: <549869.patch.cf140204da37@nixpkgs.nixlore.dev>
In-Reply-To: <549869@nixpkgs.nixlore.dev>
References: <549869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549869/commits/cf140204da377c4f3959bfb09822ab08acec99b7
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strictdoc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index 3aae31a5185d..e50dfafeb493 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -81,7 +81,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/strictdoc-project/strictdoc";
     changelog = "https://github.com/strictdoc-project/strictdoc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.puzzlewolf ];
+    maintainers = with lib.maintainers; [
+      dadada
+      puzzlewolf
+    ];
     mainProgram = "strictdoc";
   };
 })
