From: "Diamo" <github.gangly602@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] im a dumb idiot
Date: Fri, 30 Oct 2026 23:37:28 +0000
Message-ID: <581190.patch.b59680b97a07@nixpkgs.nixlore.dev>
In-Reply-To: <581190@nixpkgs.nixlore.dev>
References: <581190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581190/commits/b59680b97a076e380a48f04429780ee526fabcfc
X-GitHub-Login: diamo-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nautilus-open-any-terminal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
index 065414d4c841..2ef0e346b9ff 100644
--- a/nixos/modules/programs/nautilus-open-any-terminal.nix
+++ b/nixos/modules/programs/nautilus-open-any-terminal.nix
@@ -51,7 +51,7 @@ in
             })
             // {
               use-generic-terminal-name = cfg.useGenericTerminalName;
-            }
+            };
           lockAll = true;
         }
       ];
