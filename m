From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newCatalog: set pname
Date: Fri, 06 Feb 2026 23:06:58 +0000
Message-ID: <487790.patch.388442894c1a@nixpkgs.nixlore.dev>
In-Reply-To: <487790@nixpkgs.nixlore.dev>
References: <487790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487790/commits/388442894c1a40577c566488f285effef5690183
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/json-schema/lib.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/json-schema/lib.nix b/pkgs/data/json-schema/lib.nix
index 6dfd96b90981..7202de3ba70a 100644
--- a/pkgs/data/json-schema/lib.nix
+++ b/pkgs/data/json-schema/lib.nix
@@ -43,6 +43,7 @@ let
         derivation = drv;
         passthru = {
           name = "catalog-${name}";
+          pname = "catalog-${name}";
           internals = drv;
         }
         // lib.optionalAttrs (version != null) {
