From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.0
Date: Sat, 21 Mar 2026 15:56:52 +0000
Message-ID: <501974.c4103616701@nixpkgs.nixlore.dev>
In-Reply-To: <501974@nixpkgs.nixlore.dev>
References: <501974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501974#issuecomment-4103616701
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501974`
Commit: [`dc98d61147cec5566841c3fc2438aa8ab3cb9072`](https://github.com/NixOS/nixpkgs/commit/dc98d61147cec5566841c3fc2438aa8ab3cb9072) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc98d61147cec5566841c3fc2438aa8ab3cb9072..pull/501974/head))
Merge: [`cead59f59f91d00bc351fd830eac1d1cf6e2605f`](https://github.com/NixOS/nixpkgs/commit/cead59f59f91d00bc351fd830eac1d1cf6e2605f)

Logs: https://github.com/kybe236/nixpkgs-review-gha/actions/runs/23382942571

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- gimp-with-plugins
- gimp-with-plugins.man

  :white_check_mark: 8 packages built:

- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimp.devdoc (gimpPlugins.gimp.devdoc)
- gimp.man (gimpPlugins.gimp.man)
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- xapp-thumbnailers

---

Error logs: `x86_64-linux`

gimp-with-plugins
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/f7iv0wyqi81p7vhslsb92mcqz3ikbxpc-gimp-with-plugins-3.2.0/bin/gimp-3.0&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/qmbai9ywd5lvigv0rq1i8ap5pf4b67ym-make-shell-wrapper-hook/nix-support/setup-hook
227 wrapProgramShell /nix/store/qmbai9ywd5lvigv0rq1i8ap5pf4b67ym-make-shell-wrapper-hook/nix-support/setup-hook
222 wrapProgram /nix/store/qmbai9ywd5lvigv0rq1i8ap5pf4b67ym-make-shell-wrapper-hook/nix-support/setup-hook
6 source /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
1805 genericBuild /nix/store/s2grcjv8pklvkajk3mkh75aja5dppx6z-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- gimp-with-plugins
- gimp-with-plugins.man

  :white_check_mark: 8 packages built:

- gimp (gimpPlugins.gimp)
- gimp.dev (gimpPlugins.gimp.dev)
- gimp.devdoc (gimpPlugins.gimp.devdoc)
- gimp.man (gimpPlugins.gimp.man)
- gimpPlugins.gmic
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- xapp-thumbnailers

---

Error logs: `aarch64-linux`

gimp-with-plugins
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/mz8bilr96d0ymhyv03yl8sq1jysx76an-gimp-with-plugins-3.2.0/bin/gimp-3.0&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/0ygy2snaxznz1vjq8sqx6yyqg4vq4s52-make-shell-wrapper-hook/nix-support/setup-hook
227 wrapProgramShell /nix/store/0ygy2snaxznz1vjq8sqx6yyqg4vq4s52-make-shell-wrapper-hook/nix-support/setup-hook
222 wrapProgram /nix/store/0ygy2snaxznz1vjq8sqx6yyqg4vq4s52-make-shell-wrapper-hook/nix-support/setup-hook
6 source /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
1805 genericBuild /nix/store/baxp79r5sbdi2jz7c3czzz5ab1wd2xjj-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
