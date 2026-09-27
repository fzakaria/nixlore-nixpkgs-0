From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/readme: Remove paragraph about the inspiration for literals
Date: Sun, 27 Sep 2026 09:46:58 +0000
Message-ID: <567409.patch.2754e18b476b@nixpkgs.nixlore.dev>
In-Reply-To: <567409@nixpkgs.nixlore.dev>
References: <567409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567409/commits/2754e18b476b06882f4a837ad71e4e4380b691e8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index cc83c9e2012f..2897a2d26aa8 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -139,10 +139,6 @@ The values will be formatted as inline `<code>` elements.
 
 These literal kinds are used mostly in NixOS option documentation.
 
-This syntax is taken from [MyST](https://myst-parser.readthedocs.io/en/latest/syntax/syntax.html#roles-an-in-line-extension-point).
-Though, the feature originates from [reStructuredText](https://www.sphinx-doc.org/en/master/usage/restructuredtext/roles.html#role-manpage) with slightly different syntax.
-They are handled by `myst_role` defined per renderer. <!-- reverse references in code -->
-
 #### Admonitions
 
 Set off from the text to bring attention to something.
