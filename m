From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Sun, 17 May 2026 00:48:02 +0000
Message-ID: <505244.c4468681522@nixpkgs.nixlore.dev>
In-Reply-To: <505244@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#issuecomment-4468681522
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505244`
Commit: `122edcb9e66446241b4b245b538b39c437b4220d`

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

Error logs: `x86_64-linux`

gimp-with-plugins
<pre>
Builder called die: Cannot wrap &#x27;/nix/store/bhak0569x3gbi8385v5xnwvcbcpvcjbp-gimp-with-plugins-3.2.4/bin/gimp-3.0&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/nix-support/setup-hook
227 wrapProgramShell /nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/nix-support/setup-hook
222 wrapProgram /nix/store/rrzkvxiy2pa3v4bm5n6y6hlx9m731bmc-make-shell-wrapper-hook/nix-support/setup-hook
6 source /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
1805 genericBuild /nix/store/74ma22y9kdxjvvrrgz3q1dqnm8r4d99d-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>

---

Error logs: `aarch64-linux`

gimp-with-plugins
<pre>lsof: WARNING: can&#x27;t stat() tracefs file system /sys/kernel/debug/tracing
      Output information may be incomplete.

Builder called die: Cannot wrap &#x27;/nix/store/7vnvmjpn412wp8ali580f88l3z82ysbb-gimp-with-plugins-3.2.4/bin/gimp-3.0&#x27; because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/im97x5bp1vz909a2lf3kl83gwkdhh425-make-shell-wrapper-hook/nix-support/setup-hook
227 wrapProgramShell /nix/store/im97x5bp1vz909a2lf3kl83gwkdhh425-make-shell-wrapper-hook/nix-support/setup-hook
222 wrapProgram /nix/store/im97x5bp1vz909a2lf3kl83gwkdhh425-make-shell-wrapper-hook/nix-support/setup-hook
6 source /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90
1805 genericBuild /nix/store/hsr1isa82zn5c077dsi1w2jjjmh106ca-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
