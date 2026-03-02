From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ly: add zacharyarnaise as maintainer
Date: Mon, 02 Mar 2026 00:38:27 +0000
Message-ID: <495666.patch.2f3ff1ceef10@nixpkgs.nixlore.dev>
In-Reply-To: <495666@nixpkgs.nixlore.dev>
References: <495666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495666/commits/2f3ff1ceef1070502aace9f67c0040cf3bf81dee
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit db84e0749afe7ab5e6d28ff39af827c51e35794c)
---
 pkgs/by-name/ly/ly/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 2c6fb65a38ca..c3a2a0d5feb9 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -48,7 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "TUI display manager";
     license = lib.licenses.wtfpl;
     homepage = "https://codeberg.org/fairyglade/ly";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      zacharyarnaise
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "ly";
   };
