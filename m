From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] shader-slang: add samestep to maintainers
Date: Thu, 09 Oct 2025 14:05:07 +0000
Message-ID: <450298.patch.ad05c69f5f4f@nixpkgs.nixlore.dev>
In-Reply-To: <450298@nixpkgs.nixlore.dev>
References: <450298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450298/commits/ad05c69f5f4f774ef1daecafb64d92ed7f66f620
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shader-slang/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
index 5ae63d76d662..e6fd7ceecce5 100644
--- a/pkgs/by-name/sh/shader-slang/package.nix
+++ b/pkgs/by-name/sh/shader-slang/package.nix
@@ -131,7 +131,10 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
       llvm-exception
     ];
-    maintainers = with lib.maintainers; [ niklaskorz ];
+    maintainers = with lib.maintainers; [
+      niklaskorz
+      samestep
+    ];
     mainProgram = "slangc";
     platforms = lib.platforms.all;
   };
