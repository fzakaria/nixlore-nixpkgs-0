From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tes3cmd: enable on darwin
Date: Tue, 01 Dec 2026 23:42:12 +0000
Message-ID: <596342.patch.aec7b31177b4@nixpkgs.nixlore.dev>
In-Reply-To: <596342@nixpkgs.nixlore.dev>
References: <596342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596342/commits/aec7b31177b4ff54090e53b1efcefda4bd5c9545
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/te/tes3cmd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tes3cmd/package.nix b/pkgs/by-name/te/tes3cmd/package.nix
index 44e9ddeab3da..93637ab63f66 100644
--- a/pkgs/by-name/te/tes3cmd/package.nix
+++ b/pkgs/by-name/te/tes3cmd/package.nix
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://github.com/john-moonsugar/tes3cmd/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ marius851000 ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "tes3cmd";
   };
 })
