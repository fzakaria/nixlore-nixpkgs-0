From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib/generators: expose mkPlistData at top level
Date: Sun, 10 May 2026 11:28:48 +0000
Message-ID: <518660.patch.d3228c050ca5@nixpkgs.nixlore.dev>
In-Reply-To: <518660@nixpkgs.nixlore.dev>
References: <518660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518660/commits/d3228c050ca58548d97eda72ccdf54370500b535
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 751738a98965..6eca87c83982 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -426,7 +426,7 @@ let
         addDrvOutputDependencies
         unsafeDiscardOutputDependency
         ;
-      inherit (self.generators) mkLuaInline;
+      inherit (self.generators) mkLuaInline mkPlistData;
       inherit (self.meta)
         addMetaAttrs
         dontDistribute
