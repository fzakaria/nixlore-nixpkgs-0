From: "slashformotion" <slashformotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: 0.6.0 -> 0.7.0
Date: Sat, 02 May 2026 14:44:41 +0000
Message-ID: <515882.c4364056805@nixpkgs.nixlore.dev>
In-Reply-To: <515882@nixpkgs.nixlore.dev>
References: <515882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515882#issuecomment-4364056805
X-GitHub-Login: slashformotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output of the nix-review tool
```
➜ nix run 'nixpkgs#nixpkgs-review' -- pr 515882

================================================================================
PR #515882: radioboat: 0.6.0 -> 0.7.0
================================================================================
Author: slashformotion
Branch: slashformotion:radioboat-v0.7.0 -> NixOS:master
State: open

Description:
----------------------------------------
<!--
^ Please summarise the changes you have done and explain why they are necessary here ^

For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
For new packages please briefly describe the package or provide a link to its homepage.
-->

## Things done

<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is

... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/by-name/ra/radioboat/package.nix
================================================================================

No GitHub token provided via GITHUB_TOKEN variable.
Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=2 94b8839f8baefb8c9d78f298bafd3e1aceff9d9c:refs/nixpkgs-review/0
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
$ git worktree add /home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs 38e436af6ec1a3b1c9b666ceea098bf5ef05fc66
Preparing worktree (detached HEAD 38e436af6)
Updating files: 100% (52272/52272), done.
HEAD is now at 38e436af6 oci-cli: 3.80.0 -> 3.81.0 (#515819)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs nixpkgs-overlays=/tmp/tmp3m81vj0u -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git checkout 94b8839f8baefb8c9d78f298bafd3e1aceff9d9c
Previous HEAD position was 38e436af6 oci-cli: 3.80.0 -> 3.81.0 (#515819)
HEAD is now at 94b8839f8 Merge fe25d6eb5b79feaa3fc015b02a29bd35818ff16d into 38e436af6ec1a3b1c9b666ceea098bf5ef05fc66
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs nixpkgs-overlays=/tmp/tmp3m81vj0u -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
radioboat (0.6.0 → 0.7.0)


$ nix build --file /nix/store/8n0rqg2avm4y9kadaw29h43xgsb1acyh-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs nixpkgs-overlays=/tmp/tmp3m81vj0u' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp5obu4tc2.nix --argstr attrs-path /home/slash/.cache/nixpkgs-review/pr-515882-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/515882
--------- Report for 'x86_64-linux' ---------
1 package built:
radioboat

Logs can be found under:
/home/slash/.cache/nixpkgs-review/pr-515882-1/logs


$ /nix/store/86n4l5yri6hys3zk2mwy2azcv9prqb8j-nix-2.31.4/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmp5obu4tc2.nix --argstr attrs-path /home/slash/.cache/nixpkgs-review/pr-515882-1/attrs.nix --nix-path 'nixpkgs=/home/slash/.cache/nixpkgs-review/pr-515882-1/nixpkgs nixpkgs-overlays=/tmp/tmp3m81vj0u' /nix/store/8n0rqg2avm4y9kadaw29h43xgsb1acyh-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
b nix:i(review-shell) at .cache/nixpkgs-review/pr-515882-1
```
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
radioboat (0.6.0 → 0.7.0)
--------- Report for 'x86_64-linux' ---------
1 package built:
radioboat
