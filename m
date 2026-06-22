From: "fsnkty" <fsnkty@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] TO DROP: remove union package this is to allow an unstable system to use the module, will be kept will the PR is a draft or union reaches unstable
Date: Mon, 22 Jun 2026 04:17:22 +0000
Message-ID: <534124.patch.a2f1b677a9a1@nixpkgs.nixlore.dev>
In-Reply-To: <534124@nixpkgs.nixlore.dev>
References: <534124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534124/commits/a2f1b677a9a1a79d0cd5679a566a980de49bea5c
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/plasma6.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 41315733ad07..f391cd45a8a7 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -244,7 +244,7 @@ in
                 qtvirtualkeyboard # used by plasma-keyboard KCM
 
                 # experimental(?) Union theme
-                union
+                # union
                 ;
             })
             ++ [ (getBin kdePackages.qttools) ] # Expose qdbus in PATH
