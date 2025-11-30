From: "Gavin Rohrer" <gavin@rohrer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boogie: update license to MIT
Date: Sun, 30 Nov 2025 17:33:45 +0000
Message-ID: <466623.patch.810b5523866e@nixpkgs.nixlore.dev>
In-Reply-To: <466623@nixpkgs.nixlore.dev>
References: <466623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466623/commits/810b5523866e74ff0f535db737489db432367c58
X-GitHub-Login: gfaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boogie/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boogie/package.nix b/pkgs/by-name/bo/boogie/package.nix
index 1e200709409c..b9a8330680db 100644
--- a/pkgs/by-name/bo/boogie/package.nix
+++ b/pkgs/by-name/bo/boogie/package.nix
@@ -62,7 +62,7 @@ buildDotnetModule rec {
 
       This derivation may be used as a vim plugin to provide syntax highlighting.
     '';
-    license = lib.licenses.mspl;
+    license = lib.licenses.mit;
     mainProgram = "boogie";
     maintainers = with lib.maintainers; [ taktoa ];
     platforms = with lib.platforms; linux ++ darwin;
