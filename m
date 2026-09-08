From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.modules.mapAttrsOfSubmodule: edit doc
Date: Tue, 08 Sep 2026 14:21:38 +0000
Message-ID: <561282.patch.eab7314fbb8e@nixpkgs.nixlore.dev>
In-Reply-To: <561282@nixpkgs.nixlore.dev>
References: <561282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561282/commits/eab7314fbb8e0843d31f11e074f61eade86823f0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index b52358fbc226..ce59afc0521a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1602,7 +1602,7 @@ let
       f def;
 
   /**
-    Consume the `options` metadata of the submodules in `attrsOf submodule`.
+    Consume the `options` metadata of the submodules typed by `attrsOf submodule`.
 
     It also works with `lazyAttrsOf` and `attrsWith`.
 
