From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/forgejo: update settings example
Date: Wed, 03 Dec 2025 19:12:44 +0000
Message-ID: <467564.patch.be4eefc5c55d@nixpkgs.nixlore.dev>
In-Reply-To: <467564@nixpkgs.nixlore.dev>
References: <467564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467564/commits/be4eefc5c55d68806f1ff75843ce2dbae5ff77e7
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The
[documentation](https://forgejo.org/docs/latest/admin/config-cheat-sheet/#mailer-mailer)
only refers to PROTOCOL
---
 nixos/modules/services/misc/forgejo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index ceee3e080eb5..fc5b371a1dc5 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -340,7 +340,7 @@ in
             };
             mailer = {
               ENABLED = true;
-              MAILER_TYPE = "sendmail";
+              PROTOCOL = "sendmail";
               FROM = "do-not-reply@example.org";
               SENDMAIL_PATH = "''${pkgs.system-sendmail}/bin/sendmail";
             };
