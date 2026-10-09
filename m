From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixos/docs: fixup freeform modules docs
Date: Fri, 09 Oct 2026 09:19:31 +0000
Message-ID: <572067.patch.9d47461fce48@nixpkgs.nixlore.dev>
In-Reply-To: <572067@nixpkgs.nixlore.dev>
References: <572067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572067/commits/9d47461fce48a2380ae9a6fc2f29ea08d2f524fa
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/freeform-modules.section.md | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
index 53571025354f..0ad277bc6749 100644
--- a/nixos/doc/manual/development/freeform-modules.section.md
+++ b/nixos/doc/manual/development/freeform-modules.section.md
@@ -29,7 +29,8 @@ Most freeform submodules can also be represented as freeform records.
 The following example is equivalent to the first submodule example:
 
 ```nix
-{ lib, config, ... }: {
+{ lib, config, ... }:
+{
 
   options.settings = lib.mkOption {
     type = lib.types.record {
@@ -44,12 +45,12 @@ The following example is equivalent to the first submodule example:
           # We could also set `optional = true` instead of setting a default:
           # optional = true;
         };
+      };
     };
   };
 }
 ```
 
-::: {#ex-freeform-module .example}
 ### Freeform submodule
 
 The following shows a submodule assigning a freeform type that allows
