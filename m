From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flock: add kamadorueda to maintainers
Date: Sat, 31 Oct 2026 19:27:14 +0000
Message-ID: <581502.patch.0581acff492e@nixpkgs.nixlore.dev>
In-Reply-To: <581502@nixpkgs.nixlore.dev>
References: <581502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581502/commits/0581acff492ed372e086a6ad86a651d49c47dfc3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/fl/flock/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flock/package.nix b/pkgs/by-name/fl/flock/package.nix
index cae8ac8a8697..0410981e7f45 100644
--- a/pkgs/by-name/fl/flock/package.nix
+++ b/pkgs/by-name/fl/flock/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Cross-platform version of flock(1)";
     homepage = "https://github.com/discoteq/flock";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "flock";
     platforms = lib.platforms.all;
     license = lib.licenses.isc;
