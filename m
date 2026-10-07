From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/rl-2605: note the whisparr version split
Date: Wed, 07 Oct 2026 14:30:06 +0000
Message-ID: <571342.patch.fca943da6bf9@nixpkgs.nixlore.dev>
In-Reply-To: <571342@nixpkgs.nixlore.dev>
References: <571342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571342/commits/fca943da6bf9665ffb4280ab7df45393c219d11a
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved from rl-2611 for the 26.05 backport.

(cherry picked from commit 93518c0ad38ede30dfdda789b90dad17d12074a8)
---
 doc/release-notes/rl-2605.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 570f1dc158b6..f32ffdad3585 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -370,6 +370,8 @@
 
 - `homebox` v0.26.0 introduced a new, required value to be set, `HBOX_AUTH_API_KEY_PEPPER`. If one is not provided the module will create one, it is recommended that you back this up as it is part of API Key generation and validation.
 
+- `whisparr` is now an alias for `whisparr_2`, and `whisparr_3` is now available.
+
 - `hyphen` now supports over 40 language variants through `hyphenDicts` and now allows to enable all supported languages through `hyphenDicts.all`.
 
 - `budgie` has been updated to 10.10, please check the [upstream announcement](https://buddiesofbudgie.org/blog/budgie-10-10-released) for more details.
