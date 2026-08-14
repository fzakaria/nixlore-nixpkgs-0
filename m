From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] ammonite: add agilesteel as maintainer
Date: Fri, 14 Aug 2026 21:04:33 +0000
Message-ID: <552781.patch.1d6a64346c00@nixpkgs.nixlore.dev>
In-Reply-To: <552781@nixpkgs.nixlore.dev>
References: <552781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552781/commits/1d6a64346c0062899c8478d2554724093f017157
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/tools/ammonite/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index 6408a5f7a626..0e6857095a22 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -83,7 +83,10 @@ let
         homepage = "https://github.com/com-lihaoyi/Ammonite";
         license = lib.licenses.mit;
         mainProgram = "amm";
-        maintainers = with lib.maintainers; [ tbutter ];
+        maintainers = with lib.maintainers; [
+          agilesteel
+          tbutter
+        ];
         platforms = lib.platforms.all;
       };
     };
