From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tets/discourse: update dovecot unit name
Date: Tue, 30 Dec 2025 17:47:08 +0000
Message-ID: <475361.patch.bd5293fd0a1a@nixpkgs.nixlore.dev>
In-Reply-To: <475361@nixpkgs.nixlore.dev>
References: <475361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475361/commits/bd5293fd0a1a8363daeea185497c649342308f38
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alias for dovecot2 has been removed.
---
 nixos/tests/discourse.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index fdf427291497..20c1e09f10c2 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -188,7 +188,7 @@ in
       )
 
       client.wait_for_unit("postfix.service")
-      client.wait_for_unit("dovecot2.service")
+      client.wait_for_unit("dovecot.service")
 
       discourse.succeed(
           "sudo -u discourse discourse-rake api_key:create_master[master] >api_key",
