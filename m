From: "Skye J" <skye@skyenet.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] augeas: add skyethepinkcat as maintainer
Date: Sat, 21 Feb 2026 19:38:47 +0000
Message-ID: <492848.patch.c99642b02227@nixpkgs.nixlore.dev>
In-Reply-To: <492848@nixpkgs.nixlore.dev>
References: <492848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492848/commits/c99642b022273462a38be866fdbb21544785992b
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/augeas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/augeas/package.nix b/pkgs/by-name/au/augeas/package.nix
index 57c960087ed4..9bf1dc0600e5 100644
--- a/pkgs/by-name/au/augeas/package.nix
+++ b/pkgs/by-name/au/augeas/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://augeas.net/";
     changelog = "https://github.com/hercules-team/augeas/releases/tag/release-${finalAttrs.version}";
     mainProgram = "augtool";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ skyethepinkcat ];
     platforms = lib.platforms.unix;
   };
 })
