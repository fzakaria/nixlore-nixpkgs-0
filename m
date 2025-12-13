From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dovecot: remove dovecot2 alias
Date: Sat, 13 Dec 2025 15:31:17 +0000
Message-ID: <470461.patch.e323a8264448@nixpkgs.nixlore.dev>
In-Reply-To: <470461@nixpkgs.nixlore.dev>
References: <470461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470461/commits/e323a8264448bc1b21ed5b0f321e9a695602d207
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was here to ease the migration and can be retired for 26.05.
---
 nixos/modules/services/mail/dovecot.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index fd6972283884..94e92d233786 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -691,7 +691,6 @@ in
     environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
 
     systemd.services.dovecot = {
-      aliases = [ "dovecot2.service" ];
       description = "Dovecot IMAP/POP3 server";
       documentation = [
         "man:dovecot(1)"
