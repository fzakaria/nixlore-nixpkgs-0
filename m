From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.modules: fix typo in deprecation warning
Date: Wed, 09 Sep 2026 20:14:13 +0000
Message-ID: <561718.patch.54c3e474ef95@nixpkgs.nixlore.dev>
In-Reply-To: <561718@nixpkgs.nixlore.dev>
References: <561718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561718/commits/54c3e474ef951887d419cbe1377de044e218d5a5
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 32012302c631..8e6186a4b30a 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1173,7 +1173,7 @@ let
     in
     (
       if opt.type.deprecationMessage != null then
-        warn "The type `types.${opt.type.name}' of option `${showOption loc}' 'defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}" opt
+        warn "The type `types.${opt.type.name}' of option `${showOption loc}' defined in ${showFiles opt.declarations} is deprecated. ${opt.type.deprecationMessage}" opt
       else
         opt
     )
