From: "Rayan Amal" <rayan.amal@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove deprecated flags in system.autoUpgrade description
Date: Fri, 02 Jan 2026 08:43:21 +0000
Message-ID: <476169.patch.6454b0cf3174@nixpkgs.nixlore.dev>
In-Reply-To: <476169@nixpkgs.nixlore.dev>
References: <476169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476169/commits/6454b0cf31741e1336bbeccce4a5c76813c5dc35
X-GitHub-Login: rayanamal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
