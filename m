From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/90] nixos/cook-cli: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:13 +0000
Message-ID: <450933.patch.224b57d147ec@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/224b57d147ec552ff6bd4268f8fb5ad071b5b622
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/cook-cli.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/cook-cli.nix b/nixos/modules/services/web-apps/cook-cli.nix
index e1addb21318e..807e7471080b 100644
--- a/nixos/modules/services/web-apps/cook-cli.nix
+++ b/nixos/modules/services/web-apps/cook-cli.nix
@@ -40,7 +40,7 @@ in
       };
 
       basePath = lib.mkOption {
-        type = lib.types.str;
+        type = lib.types.path;
         default = "/var/lib/cook-cli";
         description = ''
           Path to the directory cook-cli will look for recipes.
