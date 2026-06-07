From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/61] systemd: re-enable systemd-initrd-luks-fido2 in passthru.tests
Date: Sun, 07 Jun 2026 16:47:25 +0000
Message-ID: <529192.patch.1e9305e34606@nixpkgs.nixlore.dev>
In-Reply-To: <529192@nixpkgs.nixlore.dev>
References: <529192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529192/commits/1e9305e34606fb75f5808d05d886bae6523f6752
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 7451a098ae33..6af44a1f2b30 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -791,7 +791,7 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-credentials-tpm2
           systemd-escaping
           systemd-initrd-btrfs-raid
-          # systemd-initrd-luks-fido2 # broken on master
+          systemd-initrd-luks-fido2
           systemd-initrd-luks-keyfile
           systemd-initrd-luks-empty-passphrase
           systemd-initrd-luks-password
