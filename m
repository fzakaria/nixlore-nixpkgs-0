From: "alex" <61233724+paotsaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] doc/readme: relative links on internal documentation
Date: Mon, 28 Sep 2026 09:27:06 +0000
Message-ID: <567803.patch.53f7e6cf0d88@nixpkgs.nixlore.dev>
In-Reply-To: <567803@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803/commits/53f7e6cf0d88437ddb4240aa8fdcdfd206d3f476
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index ad5bf15e47fc..59692f090531 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -2,9 +2,9 @@
 
 This directory houses the source files for the Nixpkgs manual, including
 
-- [Getting Started](https://github.com/NixOS/nixpkgs/tree/master/doc/getting-started) guides
-- [Onboarding guides](https://github.com/nixOS/nixpkgs/blob/master/doc/using-nixpkgs.md) for using Nixpkgs
-- [Language frameworks](https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks) shipped with Nixpkgs.
+- [Getting Started](./getting-started) guides
+- [Onboarding guides](./using-nixpkgs.md) for using Nixpkgs
+- [Language frameworks](./languages-frameworks) shipped with Nixpkgs.
 
 There are renderings for the [rolling release](https://nixos.org/manual/nixpkgs/unstable/) and [latest stable release](https://nixos.org/manual/nixpkgs/stable/).
 
@@ -35,9 +35,9 @@ See [Document structure](#document-structure) for a structural template.
 
 ## Building and navigating documentation locally
 
-The Nixpkgs manual is rendered by [nixos-render-docs](https://github.com/nixos/nixpkgs/tree/master/pkgs/by-name/ni/nixos-render-docs/) (sometimes abbreviated `nrd`)
+The Nixpkgs manual is rendered by [nixos-render-docs](../pkgs/by-name/ni/nixos-render-docs/) (sometimes abbreviated `nrd`).
 
-Its index is [`nav.json`](https://github.com/NixOS/nixpkgs/blob/master/doc/nav.json).
+Its index is [`nav.json`](./nav.json).
 
 ### Development environment
 
