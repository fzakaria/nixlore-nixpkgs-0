From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sstp: add enovamaker as maintainer
Date: Wed, 21 Oct 2026 12:27:21 +0000
Message-ID: <576815.patch.acab33db2c9e@nixpkgs.nixlore.dev>
In-Reply-To: <576815@nixpkgs.nixlore.dev>
References: <576815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576815/commits/acab33db2c9e74fe59d4027828f5a742319202de
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package had no maintainer; I am adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/ss/sstp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
index 0627824ce6d7..840cf89a1bc8 100644
--- a/pkgs/by-name/ss/sstp/package.nix
+++ b/pkgs/by-name/ss/sstp/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "SSTP client for Linux";
     homepage = "https://sstp-client.sourceforge.net/";
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ enovamaker ];
     license = lib.licenses.gpl2Plus;
     mainProgram = "sstpc";
   };
