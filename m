From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/meta: Fix maintainers example
Date: Wed, 06 Aug 2025 12:47:39 +0000
Message-ID: <431450.patch.efaca0c196f8@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450/commits/efaca0c196f8d9a40956a9df8b7927103514b876
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maintainers.all` does not exist, and should not exist.

Neither does `alice`, but she's a metavariable.
---
 nixos/modules/misc/meta.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index 1e75a84452f8..19886fcc29fc 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -49,7 +49,7 @@ in
         type = listOfMaintainers;
         internal = true;
         default = [ ];
-        example = lib.literalExpression ''[ lib.maintainers.all ]'';
+        example = lib.literalExpression ''[ lib.maintainers.alice ]'';
         description = ''
           List of maintainers of each module.  This option should be defined at
           most once per module.
