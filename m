From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ipatool: add kamadorueda to maintainers
Date: Mon, 09 Nov 2026 06:03:45 +0000
Message-ID: <585276.patch.cfe917632ebf@nixpkgs.nixlore.dev>
In-Reply-To: <585276@nixpkgs.nixlore.dev>
References: <585276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585276/commits/cfe917632ebfdf796840bd0a11fc92fef9eff421
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ip/ipatool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ip/ipatool/package.nix b/pkgs/by-name/ip/ipatool/package.nix
index d0d1c0ce13d7..91bc02dbf51e 100644
--- a/pkgs/by-name/ip/ipatool/package.nix
+++ b/pkgs/by-name/ip/ipatool/package.nix
@@ -63,7 +63,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/majd/ipatool";
     changelog = "https://github.com/majd/ipatool/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "ipatool";
   };
 })
