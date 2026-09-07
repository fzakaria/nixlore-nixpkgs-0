From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: fix typo
Date: Mon, 07 Sep 2026 19:04:50 +0000
Message-ID: <560990.patch.47f57f573f44@nixpkgs.nixlore.dev>
In-Reply-To: <560990@nixpkgs.nixlore.dev>
References: <560990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560990/commits/47f57f573f44bd16c0c28d3d874aec36f5d25707
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d79382fdcd67..ac285c6469dc 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -254,7 +254,7 @@ let
 
       # This function takes an empty attrset as an argument.
       # It could theoretically be replaced with its body,
-      # but such a binding is avoided to allow for earlier grabage collection.
+      # but such a binding is avoided to allow for earlier garbage collection.
       doCollect =
         { }:
         collectModules class (specialArgs.modulesPath or "") (regularModules ++ [ internalModule ]) (
