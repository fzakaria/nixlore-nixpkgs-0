From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fig2dev: fix build with gcc15
Date: Sat, 27 Sep 2025 20:14:46 +0000
Message-ID: <446748.c3342019261@nixpkgs.nixlore.dev>
In-Reply-To: <446748@nixpkgs.nixlore.dev>
References: <446748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446748#issuecomment-3342019261
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446748`
Commit: [`957e1d0b5fb8df0554e9e4812b5f262350c7276a`](https://github.com/NixOS/nixpkgs/commit/957e1d0b5fb8df0554e9e4812b5f262350c7276a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/957e1d0b5fb8df0554e9e4812b5f262350c7276a..pull/446748/head))
Merge: [`2b89705e23e842bde102c55a1dd10884c32e749e`](https://github.com/NixOS/nixpkgs/commit/2b89705e23e842bde102c55a1dd10884c32e749e)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18064253048

---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- chemtool
- clevis
- clevis.man
- cyrus-imapd
- dblatexFull
- disorderfs
- fig2dev
- fped
- rep (kakounePlugins.rep)
- luksmeta
- skribilo
- tang
- tang.man
- x11basic
- xfig

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- chemtool
- clevis
- clevis.man
- cyrus-imapd
- dblatexFull
- disorderfs
- fig2dev
- fped
- rep (kakounePlugins.rep)
- luksmeta
- skribilo
- tang
- tang.man
- x11basic
- xfig

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- rep (kakounePlugins.rep)

  :white_check_mark: 4 packages built:

- dblatexFull
- fig2dev
- skribilo
- xfig

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- asciidoc-full
- asciidoc-full-with-plugins
- asciidoc-full-with-plugins.dist
- asciidoc-full.dist
- rep (kakounePlugins.rep)

  :white_check_mark: 4 packages built:

- dblatexFull
- fig2dev
- skribilo
- xfig

Not a regression, asciidoc-full and rep are broken on master as well.
