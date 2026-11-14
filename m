From: "jasonfen" <jasonfen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terminal-space-program: add jasonfen to maintainers
Date: Sat, 14 Nov 2026 23:59:22 +0000
Message-ID: <588402.patch.498da9b80e7f@nixpkgs.nixlore.dev>
In-Reply-To: <588402@nixpkgs.nixlore.dev>
References: <588402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588402/commits/498da9b80e7f2dfdb15e8f74059dc1938e622e92
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the upstream author.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/te/terminal-space-program/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminal-space-program/package.nix b/pkgs/by-name/te/terminal-space-program/package.nix
index 115072837525..674d0d46a7f5 100644
--- a/pkgs/by-name/te/terminal-space-program/package.nix
+++ b/pkgs/by-name/te/terminal-space-program/package.nix
@@ -39,7 +39,10 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/jasonfen/terminal-space-program/blob/main/docs/version-history.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ tomasrivera ];
+    maintainers = with lib.maintainers; [
+      tomasrivera
+      jasonfen
+    ];
     mainProgram = "terminal-space-program";
   };
 })
