From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: remove warning from php docs about composer bug
Date: Wed, 29 Apr 2026 10:42:49 +0000
Message-ID: <514708.patch.70c6afab8ca3@nixpkgs.nixlore.dev>
In-Reply-To: <514708@nixpkgs.nixlore.dev>
References: <514708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514708/commits/70c6afab8ca3a4db4fa2510ac0a9021b146d0e9e
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #451395
---
 doc/languages-frameworks/php.section.md | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/doc/languages-frameworks/php.section.md b/doc/languages-frameworks/php.section.md
index a78bbf724206..ee6961b6ffc0 100644
--- a/doc/languages-frameworks/php.section.md
+++ b/doc/languages-frameworks/php.section.md
@@ -214,12 +214,6 @@ code, while others choose not to.
 
 In Nix, there are multiple approaches to building a Composer-based project.
 
-::: {.warning}
-`buildComposerProject2` has a [known bug](https://github.com/NixOS/nixpkgs/issues/451395)
-where the `vendorHash` changes every time a Composer release happens that changes the
-`autoload.php` or vendored composer code.
-:::
-
 One such method is the `php.buildComposerProject2` helper function, which serves
 as a wrapper around `mkDerivation`.
 
