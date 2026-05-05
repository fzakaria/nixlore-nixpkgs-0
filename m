From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ssh-tpm-agent: add `meta.changelog`
Date: Tue, 05 May 2026 12:27:53 +0000
Message-ID: <516845.patch.a823e71eedc0@nixpkgs.nixlore.dev>
In-Reply-To: <516845@nixpkgs.nixlore.dev>
References: <516845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516845/commits/a823e71eedc08166a22c4eb46e13e909a0d411f3
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/ssh-tpm-agent/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ss/ssh-tpm-agent/package.nix b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
index 652a0e54b744..4b898e472918 100644
--- a/pkgs/by-name/ss/ssh-tpm-agent/package.nix
+++ b/pkgs/by-name/ss/ssh-tpm-agent/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "SSH agent with support for TPM sealed keys for public key authentication";
     homepage = "https://github.com/Foxboron/ssh-tpm-agent";
+    changelog = "https://github.com/Foxboron/ssh-tpm-agent/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ sgo ];
