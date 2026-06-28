From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] podman: enable on all Unix platforms
Date: Sun, 28 Jun 2026 17:01:25 +0000
Message-ID: <536367.patch.081b0ae6ff23@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367/commits/081b0ae6ff23ba4033cd6c9392128c710c9201cd
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://podman.io/docs/installation it works at least on
FreeBSD, Linux, and macOS.

(cherry picked from commit e288608304d1f6a42d84c4b821555130db046ef0)
---
 pkgs/by-name/po/podman/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index f8314ebeefcf..b660bb611ae8 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -204,6 +204,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     teams = [ lib.teams.podman ];
     mainProgram = "podman";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
