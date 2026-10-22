From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlcipher: add enovamaker as maintainer
Date: Thu, 22 Oct 2026 12:00:17 +0000
Message-ID: <577333.patch.1b50b02ded7b@nixpkgs.nixlore.dev>
In-Reply-To: <577333@nixpkgs.nixlore.dev>
References: <577333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577333/commits/1b50b02ded7bc892b5bc8cc5a319fa4518cd071d
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlcipher has maintainers = [ ] on master. I'm adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/sq/sqlcipher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlcipher/package.nix b/pkgs/by-name/sq/sqlcipher/package.nix
index 4040b93152b9..1bc77e00120c 100644
--- a/pkgs/by-name/sq/sqlcipher/package.nix
+++ b/pkgs/by-name/sq/sqlcipher/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "sqlcipher";
     homepage = "https://www.zetetic.net/sqlcipher/";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
     platforms = lib.platforms.unix;
   };
 })
