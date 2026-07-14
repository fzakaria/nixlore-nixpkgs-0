From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] temporal-ui: add myself as maintainer
Date: Tue, 14 Jul 2026 16:50:43 +0000
Message-ID: <541870.patch.9b53712744d3@nixpkgs.nixlore.dev>
In-Reply-To: <541870@nixpkgs.nixlore.dev>
References: <541870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541870/commits/9b53712744d3c802badcc81990af1a54fe733bdc
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temporal-ui-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/temporal-ui-server/package.nix b/pkgs/by-name/te/temporal-ui-server/package.nix
index 4f681cba6af2..84cd5e553621 100644
--- a/pkgs/by-name/te/temporal-ui-server/package.nix
+++ b/pkgs/by-name/te/temporal-ui-server/package.nix
@@ -40,6 +40,9 @@ buildGoModule (finalAttrs: {
     '';
     mainProgram = "temporal-ui-server";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ breakds ];
+    maintainers = with lib.maintainers; [
+      breakds
+      jlesquembre
+    ];
   };
 })
