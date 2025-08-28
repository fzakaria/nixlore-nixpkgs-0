From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/doc/manual/development/option-types: add note about `path` values to shorthandOnlyDefinesConfig
Date: Thu, 28 Aug 2025 17:14:14 +0000
Message-ID: <437972.patch.7728b9c9029a@nixpkgs.nixlore.dev>
In-Reply-To: <437972@nixpkgs.nixlore.dev>
References: <437972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437972/commits/7728b9c9029ad8e62ee2f1903401d920489718b1
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/option-types.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index b7b9f04acd95..96ea8ae79f55 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -290,6 +290,8 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
         With this option enabled, defining a non-`config` section
         requires using a function:
         `the-submodule = { ... }: { options = { ... }; }`.
+        Note that this behavior does *not* apply to [path values](https://nix.dev/manual/nix/latest/language/types.html#type-path),
+        similar to how it does not apply to [function values](https://nix.dev/manual/nix/latest/language/types.html#type-function).
 
 `types.deferredModule`
 
