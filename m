From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] php*: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:35 +0000
Message-ID: <568700.patch.bf781a175182@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/bf781a175182e0828b037a8583b72e28651d8ee2
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 98d73b639e79..d8732665a9a5 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -431,6 +431,7 @@ let
               "out"
               "dev"
             ];
+            identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "php" finalAttrs.version;
           };
         };
         final = attrs // (lib.toExtension phpAttrsOverrides) final attrs;
