From: "alex p" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] doc/readme: reference releases at top
Date: Mon, 28 Sep 2026 09:27:03 +0000
Message-ID: <567803.patch.844ee0e38a02@nixpkgs.nixlore.dev>
In-Reply-To: <567803@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803/commits/844ee0e38a02380186998909aa84f502fe0e27fb
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index cee8f68bc484..d93873598b70 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -1,6 +1,12 @@
 # Contributing to the Nixpkgs manual
 
-This directory houses the source files for the Nixpkgs manual.
+This directory houses the source files for the Nixpkgs manual, including
+
+- [Getting Started](https://github.com/NixOS/nixpkgs/tree/master/doc/getting-started) guides
+- [Onboarding guides](https://github.com/nixOS/nixpkgs/blob/master/doc/using-nixpkgs.md) for using Nixpkgs
+- [Language frameworks](https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks) shipped with Nixpkgs.
+
+There are [Unstable (from master)](https://nixos.org/manual/nixpkgs/unstable/) and [Stable (from latest release)](https://nixos.org/manual/nixpkgs/stable/) renderings.
 
 > [!NOTE]
 >
@@ -15,9 +21,6 @@ When writing new docs use **Progressive Disclosure:**
 
 Use our [style guide](./styleguide.md) for more in depth guidance on writing good documentation.
 
-Documentation about Nixpkgs belongs here.
-This includes getting started guides and onboarding guides for *using* Nixpkgs and the language frameworks it ships.
-
 Write **guides** task-first: lead with a working example, then explain in prose.
 Write **reference** as the specification of functions and attributes.
 
@@ -30,10 +33,6 @@ nix-repl> :doc lib.mapAttrsToList
 
 See [Document structure](#document-structure) for a structural template.
 
-Rendered documentation:
-- [Unstable (from master)](https://nixos.org/manual/nixpkgs/unstable/)
-- [Stable (from latest release)](https://nixos.org/manual/nixpkgs/stable/)
-
 The rendering tool is [nixos-render-docs](../pkgs/by-name/ni/nixos-render-docs), sometimes abbreviated `nrd`.
 
 ## Contributing to this documentation
