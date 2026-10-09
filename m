From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/21] doc/readme: remove redundant structure instruction
Date: Fri, 09 Oct 2026 09:16:10 +0000
Message-ID: <572065.patch.073b855743be@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/073b855743bedd8f650d13cd0a3647b4bef08503
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It repeats what is fundamentally `Show, Don't Tell` in the styleguide.
---
 doc/README.md | 31 -------------------------------
 1 file changed, 31 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 861899662521..8e7b0ac0213e 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -192,37 +192,6 @@ You, as the writer of documentation, are still in charge of its content.
 
 **For prose style, see the [documentation style guide](./styleguide.md).**
 
-### Examples first
-
-Put examples before detailed explanations (see the [style guide](./styleguide.md) for the rationale).
-
-Use this structure for each documented item:
-
-1. Title
-2. Abstract (optional, one sentence max)
-3. Example
-4. Explanation (details, edge cases, types, defaults)
-
-Rendered example:
-
-````markdown
-## `lib.toUpper`
-
-Converts all characters in a string to uppercase.
-
-:::{.example #ex-lib-toUpper}
-# Converting a string to uppercase
-```nix
-lib.toUpper "hello"
-=> "HELLO"
-```
-
-:::
-
-Only acts on ASCII characters.
-Unicode characters are passed through unchanged.
-````
-
 ### Writing Function Documentation
 
 Function documentation is *reference documentation*, for which
