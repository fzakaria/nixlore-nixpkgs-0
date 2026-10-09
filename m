From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] doc/readme: clarify Documentation Conventions
Date: Fri, 09 Oct 2026 09:16:12 +0000
Message-ID: <572065.patch.a60aa88fac6b@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/a60aa88fac6b7100a0254adbb32109e54bccdc3c
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 693a1471ffc0..032df28340b6 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -73,13 +73,11 @@ To test redirects, perform a browser refresh, as browsers do not re-run client J
 
 ## Documentation conventions
 
-In an effort to keep the Nixpkgs manual in a consistent style, please follow the conventions below, unless they prevent you from properly documenting something.
-In that case, please open an issue about the particular documentation convention and tag it with a "needs: documentation" label.
-When needed, each convention explains why it exists, so you can make a decision whether to follow it or not based on your particular case.
-Note that these conventions are about the **structure** of the manual (and its source files), not about the content that goes in it.
-You, as the writer of documentation, are still in charge of its content.
+The Nixpkgs manual follows a set of conventions.
 
-**For prose style, see the [documentation style guide](./styleguide.md).**
+* prose follows the [style guide](./styleguide.md);
+* source file follows custom [markdown syntax](#syntax);
+* technical writing follows [Diátaxis](https://nix.dev/contributing/documentation/diataxis).
 
 ### Writing Function Documentation
 
