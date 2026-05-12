From: "Nathan Gill" <n@ngill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdparanoia-iii: add maintainer `olduser101`
Date: Tue, 12 May 2026 12:04:39 +0000
Message-ID: <519402.patch.3103c5d052ab@nixpkgs.nixlore.dev>
In-Reply-To: <519402@nixpkgs.nixlore.dev>
References: <519402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519402/commits/3103c5d052abbda54914f9ecd9b55e9d75daebfe
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdparanoia-iii/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cd/cdparanoia-iii/package.nix b/pkgs/by-name/cd/cdparanoia-iii/package.nix
index 39d5bfb97b32..644e2450431f 100644
--- a/pkgs/by-name/cd/cdparanoia-iii/package.nix
+++ b/pkgs/by-name/cd/cdparanoia-iii/package.nix
@@ -171,6 +171,9 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
       lgpl21Plus
     ];
+    maintainers = with lib.maintainers; [
+      olduser101
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "cdparanoia";
   };
