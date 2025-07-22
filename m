From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/doc/mailman: fix syntax in code block
Date: Tue, 22 Jul 2025 14:23:39 +0000
Message-ID: <427460.patch.d3caafc32f68@nixpkgs.nixlore.dev>
In-Reply-To: <427460@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460/commits/d3caafc32f68040ba90848d73555c8ed304af02d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/mailman.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.md b/nixos/modules/services/mail/mailman.md
index d5a8e5ba84fa..341c3d6744b6 100644
--- a/nixos/modules/services/mail/mailman.md
+++ b/nixos/modules/services/mail/mailman.md
@@ -19,8 +19,8 @@ For a basic configuration with Postfix as the MTA, the following settings are su
       local_recipient_maps = [ "hash:/var/lib/mailman/data/postfix_lmtp" ];
       relay_domains = [ "hash:/var/lib/mailman/data/postfix_domains" ];
       smtpd_tls_chain_files = [
-        config.security.acme.certs."lists.example.org".directory + "/full.pem"
-        config.security.acme.certs."lists.example.org".directory + "/key.pem"
+        (config.security.acme.certs."lists.example.org".directory + "/full.pem")
+        (config.security.acme.certs."lists.example.org".directory + "/key.pem")
       ];
     };
   };
