From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cspell: add kamadorueda to maintainers
Date: Sat, 31 Oct 2026 20:35:17 +0000
Message-ID: <581522.patch.ab199bb88280@nixpkgs.nixlore.dev>
In-Reply-To: <581522@nixpkgs.nixlore.dev>
References: <581522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581522/commits/ab199bb882806e1bc4254f1efe74cfa1ae6fa413
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/cs/cspell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/cspell/package.nix b/pkgs/by-name/cs/cspell/package.nix
index bfa5032dc588..e04751a5c2ef 100644
--- a/pkgs/by-name/cs/cspell/package.nix
+++ b/pkgs/by-name/cs/cspell/package.nix
@@ -98,6 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/streetsidesoftware/cspell/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "cspell";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
