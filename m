From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/davis: fix typo in option description
Date: Thu, 18 Jun 2026 14:49:59 +0000
Message-ID: <533002.patch.b740a379bc01@nixpkgs.nixlore.dev>
In-Reply-To: <533002@nixpkgs.nixlore.dev>
References: <533002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533002/commits/b740a379bc01f900eff8c429e4c79671a961fc0f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to trigger a manual rebuild on 26.05

(cherry picked from commit 2aaeb5b4dc175b7b9ac86e0bf0d8c4a327b5d28e)
---
 nixos/modules/services/web-apps/davis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
index feb13b8bf87c..6a596f56d1b5 100644
--- a/nixos/modules/services/web-apps/davis.nix
+++ b/nixos/modules/services/web-apps/davis.nix
@@ -189,7 +189,7 @@ in
       name = lib.mkOption {
         type = lib.types.nullOr lib.types.str;
         default = "davis";
-        description = "Database name, only used when the databse is created locally.";
+        description = "Database name, only used when the database is created locally.";
       };
       createLocally = lib.mkOption {
         type = lib.types.bool;
