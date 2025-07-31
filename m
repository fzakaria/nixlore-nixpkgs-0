From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] promptfoo: add jk as maintainer
Date: Thu, 31 Jul 2025 15:04:27 +0000
Message-ID: <429871.patch.0999330aac10@nixpkgs.nixlore.dev>
In-Reply-To: <429871@nixpkgs.nixlore.dev>
References: <429871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429871/commits/0999330aac10eec56b588c1076166a6c7465e2d7
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add myself as a maintainer
---
 pkgs/by-name/pr/promptfoo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index c8dd41207455..59fd92e07283 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -25,6 +25,9 @@ buildNpmPackage rec {
     homepage = "https://www.promptfoo.dev/";
     changelog = "https://github.com/promptfoo/promptfoo/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.nathanielbrough ];
+    maintainers = with lib.maintainers; [
+      nathanielbrough
+      jk
+    ];
   };
 }
