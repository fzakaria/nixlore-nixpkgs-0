From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] fwupd-efi: add boot security team to maintainers
Date: Wed, 05 Aug 2026 02:31:55 +0000
Message-ID: <549373.patch.50a3a38d5dc5@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/50a3a38d5dc56e0c264c4382e602232cbc0fbc20
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd-efi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index a828b1ed60eb..e1691b838d3d 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -54,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://fwupd.org/";
     maintainers = [ ];
+    teams = [ lib.teams.boot-security ];
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
   };
