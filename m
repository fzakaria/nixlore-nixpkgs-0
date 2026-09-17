From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-tpad: fix license
Date: Thu, 17 Sep 2026 09:26:34 +0000
Message-ID: <564149.patch.7ef226e80b78@nixpkgs.nixlore.dev>
In-Reply-To: <564149@nixpkgs.nixlore.dev>
References: <564149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564149/commits/7ef226e80b780c0b4ec39da3d8218a320e37cffd
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/misc/tmux-plugins/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 4bc44a3dff21..307cfaf2b7de 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1376,7 +1376,7 @@ in
     meta = {
       homepage = "https://github.com/Subbeh/tmux-tpad";
       description = "Tmux scratchpad plugin";
-      license = lib.licenses.mit;
+      license = lib.licenses.gpl3;
       platforms = lib.platforms.unix;
       maintainers = with lib.maintainers; [ anned20 ];
     };
