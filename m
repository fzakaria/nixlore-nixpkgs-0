From: "Enjeck C." <patrathewhiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] doc: drop the finding-examples section
Date: Mon, 20 Jul 2026 03:02:46 +0000
Message-ID: <543682.patch.8ddc1668f7a2@nixpkgs.nixlore.dev>
In-Reply-To: <543682@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682/commits/8ddc1668f7a27e6593f92d4429d7a3ae536ab291
X-GitHub-Login: enjeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 14 --------------
 doc/redirects.json                             |  9 ---------
 2 files changed, 23 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 6fb874e82616..6d69739f7cf4 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -4,20 +4,6 @@
 
 Package JavaScript applications with the tools below.
 
-## Getting unstuck / finding code examples {#javascript-finding-examples}
-
-The links below help you find existing packages to learn from.
-
-### GitHub {#javascript-finding-examples-github}
-
-- Searching Nix files for `yarnConfigHook`: <https://github.com/search?q=yarnConfigHook+language%3ANix&type=code>
-- Searching `flake.nix` files for `yarnConfigHook`: <https://github.com/search?q=yarnConfigHook+path%3A**%2Fflake.nix&type=code>
-
-### GitLab {#javascript-finding-examples-gitlab}
-
-- Searching Nix files for `yarnConfigHook`: <https://gitlab.com/search?scope=blobs&search=yarnConfigHook+extension%3Anix>
-- Searching `flake.nix` files for `yarnConfigHook`: <https://gitlab.com/search?scope=blobs&search=yarnConfigHook+filename%3Aflake.nix>
-
 ## Tools overview {#javascript-tools-overview}
 
 ## General principles {#javascript-general-principles}
diff --git a/doc/redirects.json b/doc/redirects.json
index 19ac1ce89977..7316f3e1c63d 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3764,15 +3764,6 @@
   "javascript-introduction": [
     "index.html#javascript-introduction"
   ],
-  "javascript-finding-examples": [
-    "index.html#javascript-finding-examples"
-  ],
-  "javascript-finding-examples-github": [
-    "index.html#javascript-finding-examples-github"
-  ],
-  "javascript-finding-examples-gitlab": [
-    "index.html#javascript-finding-examples-gitlab"
-  ],
   "javascript-tools-overview": [
     "index.html#javascript-tools-overview"
   ],
