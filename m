From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.linux-builder{-x86_64,-vz}: adopt
Date: Thu, 10 Sep 2026 22:46:33 +0000
Message-ID: <562008.patch.c641fb64b749@nixpkgs.nixlore.dev>
In-Reply-To: <562008@nixpkgs.nixlore.dev>
References: <562008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562008/commits/c641fb64b7499da807a1d75f9bd55ce435f6a27a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was surprised to learn these packages had no dedicated maintainers.
Now they will.
---
 nixos/modules/profiles/nix-builder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/nix-builder.nix b/nixos/modules/profiles/nix-builder.nix
index 66f9d3fda22a..7d1a658f07c1 100644
--- a/nixos/modules/profiles/nix-builder.nix
+++ b/nixos/modules/profiles/nix-builder.nix
@@ -225,6 +225,7 @@ in
           mainProgram = "create-builder";
           description = "Create a Linux builder VM for macOS";
           platforms = lib.platforms.darwin;
+          maintainers = with lib.maintainers; [ booxter ];
         };
         passthru = {
           # Let users in the repl inspect the config
