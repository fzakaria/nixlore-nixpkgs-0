From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nixos-vars: remove TODO related to merging from the age backend
Date: Wed, 29 Jul 2026 18:52:20 +0000
Message-ID: <547171.patch.c52460018567@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/c524600185673dae90d1aa210805d5b90fbe9c1c
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lassulus told me in the PR review that one can use mkForce to do this
already
---
 pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index 7ce6f8e80ef6..a0cc473705ea 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -126,8 +126,6 @@ in
         options.age = {
           publicKeys = lib.mkOption {
             type = lib.types.listOf lib.types.str;
-            # TODO: this will merge the lists, which is not what we want,
-            # right? 🤔
             default = cfg.publicKeys;
             description = "Age public keys to encrypt to";
           };
