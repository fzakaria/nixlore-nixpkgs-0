From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] fwupd-efi: add description
Date: Wed, 05 Aug 2026 02:31:57 +0000
Message-ID: <549373.patch.6ac8da4ba06d@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373/commits/6ac8da4ba06d7ee4371a5b35a2faf3cda221f276
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd-efi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index 1879161a4e5d..dbabf33c6b7e 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    description = "EFI Application used by uefi-capsule plugin in fwupd";
     inherit (fwupd.meta)
       homepage
       maintainers
