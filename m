From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox-x: Drop OPNA2608 from meta.maintainers
Date: Tue, 20 Oct 2026 10:09:58 +0000
Message-ID: <576322.patch.7d0c6ec72a24@nixpkgs.nixlore.dev>
In-Reply-To: <576322@nixpkgs.nixlore.dev>
References: <576322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576322/commits/7d0c6ec72a24454ecfac0ab2750af7df1701d5f0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosbox-x/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/do/dosbox-x/package.nix b/pkgs/by-name/do/dosbox-x/package.nix
index dad8b9f33752..8e78ea72ce19 100644
--- a/pkgs/by-name/do/dosbox-x/package.nix
+++ b/pkgs/by-name/do/dosbox-x/package.nix
@@ -165,7 +165,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       hughobrien
-      OPNA2608
     ];
     platforms = lib.platforms.unix;
     mainProgram = "dosbox-x";
