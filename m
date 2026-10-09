From: "alex" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] doc/readme: remove mention of intention to document doc-string
Date: Fri, 09 Oct 2026 09:16:26 +0000
Message-ID: <572065.patch.ec1851cf9972@nixpkgs.nixlore.dev>
In-Reply-To: <572065@nixpkgs.nixlore.dev>
References: <572065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572065/commits/ec1851cf997255d1218511e1e52717a40e965909
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 307c3ab21ea4..3e6a9657ed50 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -17,13 +17,6 @@ The NixOS manual is found at [nixpkgs/nixos](../nixos/doc/manual).
 > If you would like to help, [get in touch](#getting-help) with the Documentation Team!
 >
 
-We are actively working to generate reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code, which also lets you view it locally with the `:doc` command in `nix repl`, e.g.:
-
-```
-nix-repl> :l <nixpkgs>
-nix-repl> :doc lib.mapAttrsToList
-```
-
 ## Building and navigating documentation locally
 
 The Nixpkgs manual is rendered by [`nixos-render-docs`](../pkgs/by-name/ni/nixos-render-docs/).
