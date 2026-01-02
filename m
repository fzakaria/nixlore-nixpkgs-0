From: "Rayan Amal" <rayan.amal@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove deprecated flags in auto-upgrade.nix
Date: Fri, 02 Jan 2026 08:18:11 +0000
Message-ID: <476157.patch.12f25a7aa9cb@nixpkgs.nixlore.dev>
In-Reply-To: <476157@nixpkgs.nixlore.dev>
References: <476157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476157/commits/12f25a7aa9cbd9dbb1990c6469f6db000aa9a567
X-GitHub-Login: rayanamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The --update-input flag concerning flakes is deprecated now, see: https://nix.dev/manual/nix/2.25/command-ref/new-cli/nix3-build#opt-update-input
---
 nixos/modules/tasks/auto-upgrade.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 7028c0be444d..b20992b23637 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -83,10 +83,6 @@ in
         ];
         description = ''
           Any additional flags passed to {command}`nixos-rebuild`.
-
-          If you are using flakes and use a local repo you can add
-          {command}`[ "--update-input" "nixpkgs" "--commit-lock-file" ]`
-          to update nixpkgs.
         '';
       };
 
