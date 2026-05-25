From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] lib.attrsets.mapAttrsRecursive: beta reduce
Date: Mon, 25 May 2026 03:59:31 +0000
Message-ID: <523872.patch.442c1d929674@nixpkgs.nixlore.dev>
In-Reply-To: <523872@nixpkgs.nixlore.dev>
References: <523872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523872/commits/442c1d929674ea685afc703ba08fb2bf7289ec0d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 41e09decb7af..d4c446cebcb5 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1158,7 +1158,7 @@ rec {
     mapAttrsRecursive :: ([String] -> a -> b) -> AttrSet -> AttrSet
     ```
   */
-  mapAttrsRecursive = f: set: mapAttrsRecursiveCond (as: true) f set;
+  mapAttrsRecursive = mapAttrsRecursiveCond (as: true);
 
   /**
     Like `mapAttrsRecursive`, but it takes an additional predicate that tells it whether to recurse into an attribute set.
