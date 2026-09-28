From: "alex p" <senhoralexandrepinto@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] doc/readme: remove paragraph breaks
Date: Mon, 28 Sep 2026 09:27:08 +0000
Message-ID: <567803.patch.7c280f091ae8@nixpkgs.nixlore.dev>
In-Reply-To: <567803@nixpkgs.nixlore.dev>
References: <567803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567803/commits/7c280f091ae846b040767cc4b2b14e6c6e557ec2
X-GitHub-Login: paotsaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 540e84cd11a5..8e9287038c71 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -36,7 +36,6 @@ See [Document structure](#document-structure) for a structural template.
 ## Building and navigating documentation locally
 
 The Nixpkgs manual is rendered by [`nixos-render-docs`](../pkgs/by-name/ni/nixos-render-docs/).
-
 Its index is [`nav.json`](./nav.json).
 
 ### Development environment
@@ -51,13 +50,11 @@ $ nix-shell
 ### Live preview
 
 Within the developer environment, run [`devmode`](../pkgs/by-name/de/devmode/README.md) for a live preview while editing the manual.
-
 If the `nixos-render-docs` source-code changes, `devmode` must be restarted.
 
 ### Building the docs
 
 To build the documentation, run `nix-build doc`.
-
 A successful build is stored in `./result/share/doc/nixpkgs/manual.html`.
 
 ### Testing redirects
