From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve: fix license
Date: Tue, 06 Oct 2026 20:08:16 +0000
Message-ID: <571014.patch.f7ee1ea07ff0@nixpkgs.nixlore.dev>
In-Reply-To: <571014@nixpkgs.nixlore.dev>
References: <571014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571014/commits/f7ee1ea07ff015122ac91140a9248763f1398312
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/op/openobserve/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index d241d279b529..05e206f61b4b 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -253,7 +253,7 @@ else
       meta = commonMeta // {
         homepage = "https://github.com/openobserve/openobserve";
         changelog = "https://github.com/openobserve/openobserve/releases/tag/v${finalAttrs.version}";
-        license = lib.licenses.asl20;
+        license = lib.licenses.agpl3Plus;
         platforms = lib.platforms.linux ++ lib.platforms.darwin;
       };
     }
