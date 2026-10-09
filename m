From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pam (u2f): fix typo in option description
Date: Fri, 09 Oct 2026 18:36:22 +0000
Message-ID: <572212.patch.cdf9dada27e5@nixpkgs.nixlore.dev>
In-Reply-To: <572212@nixpkgs.nixlore.dev>
References: <572212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572212/commits/cdf9dada27e54c6fd94aca664a6f183dfc341a96
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index fb3be94e3b1f..bccb4c45957a 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -2283,8 +2283,8 @@ in
                 Setting origin to an host independent value will allow you to
                 reuse credentials across machines
 
-                When using {command}`pamu2fcfg`, you can specify your
-                application ID with the `-o` flag.
+                When using {command}`pamu2fcfg`, you can specify the origin
+                with the `-o` flag.
 
                 More information can be found [here](https://developers.yubico.com/pam-u2f/Manuals/pam_u2f.8.html)
               '';
